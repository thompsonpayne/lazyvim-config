-- if true then
--   return {}
-- end
return {
  {
    "stevearc/conform.nvim",
    cmd = { "ConformInfo" },
    opts = {
      formatters_by_ft = {
        ["liquid"] = { "prettierd" },
        -- you might also want to format HTML inside .liquid or other related types:
        -- ["html"] = { "prettierd" },

        templ = { "templ" },

        -- Use clang-format instead of clangd LSP for C/C++
        c = { "clang-format" },
        cpp = { "clang-format" },

        -- java = { "google-java-format" }, -- disabled: using jdtls with custom eclipse-formatter.xml
      },
      formatters = {
        -- jq for JSON formatting
        jq = {
          command = "jq",
          args = { "." },
          stdin = true,
        },
        -- override or specify how prettier should be invoked
        prettier = {
          -- Use npx to access prettier since it's not in direct PATH
          command = "npx",
          args = { "prettier", "--stdin-filepath", "$FILENAME" },
        },

        -- Configuration for clang-format
        ["clang-format"] = {
          command = "clang-format",
          args = { "--assume-filename", "$FILENAME" },
          stdin = true,
        },

        -- Let each project's .sqlfluff choose the dialect (postgres, sqlite, ...).
        -- LazyVim's lang.sql extra otherwise pins --dialect=ansi, which rejects
        -- valid Postgres/SQLite syntax.
        sqlfluff = {
          args = { "format", "-" },
          condition = function(_, ctx)
            return vim.fs.find({ ".sqlfluff" }, { path = ctx.dirname, upward = true })[1] ~= nil
          end,
        },
      },
    },
  },
}
