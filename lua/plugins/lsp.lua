return {
  -- Configure noice.nvim for LSP hover borders
  {
    "folke/noice.nvim",
    opts = {
      presets = {
        lsp_doc_border = true, -- add border to hover docs and signature help
      },
    },
  },

  -- Add borders to nvim-cmp completion menu
  -- {
  --   "hrsh7th/nvim-cmp",
  --   opts = function(_, opts)
  --     local cmp = require("cmp")
  --     opts.window = {
  --       completion = cmp.config.window.bordered(),
  --       documentation = cmp.config.window.bordered(),
  --     }
  --     return opts
  --   end,
  -- },
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      opts.diagnostics = opts.diagnostics or {}
      opts.diagnostics.float = vim.tbl_extend("force", opts.diagnostics.float or {}, {
        border = "rounded",
      })
      opts.servers = opts.servers or {}
      opts.servers["*"] = opts.servers["*"] or {}
      opts.servers["*"].keys = opts.servers["*"].keys or {}
      table.insert(opts.servers["*"].keys, {
        "<leader>cL",
        function()
          if vim.fn.exists(":lsp") == 2 then
            vim.cmd("lsp restart") -- Nvim 0.12+
          else
            vim.cmd("LspRestart") -- Nvim 0.11 and older
          end
        end,
        desc = "LSP Restart",
      })
      -- Postgres Language Server owns SQL; sqls has no DB connection and no
      -- navigation, so don't start it as well.
      opts.servers.sqls = { enabled = false }
    end,
  },
  {
    -- pgls now owns SQL diagnostics; sqlfluff stays as Conform's formatter only.
    "mfussenegger/nvim-lint",
    opts = function(_, opts)
      if opts.linters_by_ft.sql then
        opts.linters_by_ft.sql = vim.tbl_filter(function(name)
          return name ~= "sqlfluff"
        end, opts.linters_by_ft.sql)
      end
    end,
  },
  -- {
  --   "saghen/blink.cmp",
  --   opts = {
  --     completion = {
  --       menu = {
  --         border = "rounded",
  --         winhighlight = "Normal:BlinkCmpDoc,FloatBorder:BlinkCmpDocBorder,CursorLine:BlinkCmpDocCursorLine,Search:None",
  --       },
  --       documentation = {
  --         window = {
  --           border = "rounded",
  --         },
  --       },
  --     },
  --   },
  -- },
}
