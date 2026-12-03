-- Align LazyVim's Oxc extra with Vite+ projects, where lint/fmt config lives
-- in the `lint` and `fmt` blocks of `vite.config.ts` instead of standalone
-- `.oxlintrc.*` / `.oxfmtrc.*` files.
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        oxlint = {
          -- LazyVim's oxc extra only looks for standalone Oxlint config files
          -- (relative to the git root). Fall back to a Vite+ `vite.config.ts`
          -- that contains a `lint` block.
          root_dir = function(bufnr, on_dir)
            local fname = vim.api.nvim_buf_get_name(bufnr)

            local markers = { ".oxlintrc.json", ".oxlintrc.jsonc", "oxlint.config.ts" }
            local root = vim.fs.root(fname, markers)

            if not root then
              local git = vim.fs.root(fname, ".git")
              if git then
                root = vim.fs.root(git, markers)
              end
            end

            if not root then
              local vite = vim.fs.find("vite.config.ts", { path = fname, upward = true })[1]
              if vite then
                local content = table.concat(vim.fn.readfile(vite), "\n")
                if content:find("vite%-plus") and content:find("lint:") then
                  root = vim.fs.dirname(vite)
                end
              end
            end

            if root then
              on_dir(root)
            end
          end,
          -- Keep fixes on par with `vp lint --fix` instead of applying
          -- dangerous fixes the project gate would not apply.
          settings = { fixKind = "safe_fix" },
        },
      },
    },
  },
  {
    "stevearc/conform.nvim",
    optional = true,
    opts = function(_, opts)
      -- `vp fmt` spends ~1s starting the CLI; the `oxfmt` bundled inside
      -- `vite-plus` formats the same way in ~0.25s. But oxfmt cannot read the
      -- `fmt` block in `vite.config.ts` itself (`vp` resolves that config and
      -- hands it to oxfmt), so dump `fmt` once per `vite.config.ts` revision via
      -- `vite-plus` - the same code path `vp` uses - and pass it with `-c`.
      -- The cache keeps editor output identical to `vp fmt` (Svelte 80 columns,
      -- Tailwind class sorting, ...) without any duplicate project config.
      local cache_dir = vim.fs.joinpath(vim.fn.stdpath("cache"), "oxfmt")

      -- `oxfmt` is a transitive dependency, so pnpm never links it into
      -- node_modules/.bin. Probe the virtual store, then Mason.
      local function find_oxfmt(root)
        local candidates = {
          root .. "/node_modules/.bin/oxfmt",
          root .. "/node_modules/.pnpm/node_modules/.bin/oxfmt",
        }
        vim.list_extend(
          candidates,
          vim.fn.glob(root .. "/node_modules/.pnpm/oxfmt@*/node_modules/oxfmt/bin/oxfmt", false, true)
        )
        for _, path in ipairs(candidates) do
          if vim.fn.executable(path) == 1 then
            return path
          end
        end
        local mason = vim.fn.exepath("oxfmt")
        return mason ~= "" and mason or nil
      end

      ---@return string|nil config JSON mirroring `vite.config.ts`'s `fmt` block
      local function dump_fmt(root)
        local vite = root .. "/vite.config.ts"
        if vim.fn.filereadable(vite) == 0 then
          return nil
        end

        local out = vim.fs.joinpath(cache_dir, vim.fn.sha256(root):sub(1, 16) .. ".json")
        if vim.fn.filereadable(out) == 1 and vim.fn.getftime(out) >= vim.fn.getftime(vite) then
          return out
        end

        local node = vim.fn.exepath("node")
        if node == "" then
          return nil
        end
        vim.fn.mkdir(cache_dir, "p")
        local script = table.concat({
          "const [cfg, out] = process.argv.slice(1);",
          "import('vite-plus').then(async (m) => {",
          "  const c = await m.resolveConfigFromFile(cfg);",
          "  require('node:fs').writeFileSync(out, JSON.stringify(c.fmt || {}));",
          "});",
        })
        local ok, res = pcall(function()
          return vim.system({ node, "-e", script, vite, out }, { cwd = root }):wait(20000)
        end)
        if not ok or not res or res.code ~= 0 or vim.fn.filereadable(out) == 0 then
          vim.notify("conform: could not read vite.config fmt, falling back to vp fmt", vim.log.levels.WARN)
          return nil
        end
        return out
      end

      local function root_of(ctx)
        local filename = ctx.filename
        if not filename or filename == "" then
          filename = vim.api.nvim_buf_get_name(ctx.buf or 0)
        end
        return vim.fs.root(filename, { "vite.config.ts", "package.json" }) or vim.fs.dirname(filename)
      end

      -- command and args must agree, so resolve them together and memoize per
      -- vite.config revision.
      local memo = {}
      local function spec(root)
        local mtime = vim.fn.getftime(root .. "/vite.config.ts")
        if memo[root] and memo[root].mtime == mtime then
          return memo[root]
        end

        local oxfmt = find_oxfmt(root)
        local fmt = oxfmt and dump_fmt(root)
        local vp = root .. "/node_modules/.bin/vp"
        local result
        if oxfmt and fmt then
          result = { mtime = mtime, cmd = oxfmt, args = { "-c", fmt, "--stdin-filepath", "$FILENAME" } }
        elseif vim.fn.executable(vp) == 1 then
          result = { mtime = mtime, cmd = vp, args = { "fmt", "--stdin-filepath", "$FILENAME" } }
        else
          result = { mtime = mtime, cmd = oxfmt or "oxfmt", args = { "--stdin-filepath", "$FILENAME" } }
        end
        memo[root] = result
        return result
      end

      opts.formatters = opts.formatters or {}
      opts.formatters.oxfmt = vim.tbl_deep_extend("force", opts.formatters.oxfmt or {}, {
        command = function(_, ctx)
          return spec(root_of(ctx)).cmd
        end,
        args = function(_, ctx)
          return spec(root_of(ctx)).args
        end,
        -- Only needed by Mason's build, which looks for svelte/compiler next to
        -- its own install instead of the project's node_modules.
        env = function(_, ctx)
          return { NODE_PATH = root_of(ctx) .. "/node_modules" }
        end,
      })
    end,
  },
}
