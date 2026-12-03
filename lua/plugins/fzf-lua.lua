return {
  {
    "ibhagwan/fzf-lua",
    lazy = true,

    -- usage: use opts function to extend the default config carefully
    opts = function(_, opts)
      local config = require("fzf-lua.config")

      -- 1. Setup 'files' (Find Files) to show hidden AND ignored files
      opts.files = opts.files or {}
      opts.files.fd_opts =
        [[--color=never --type f --hidden --follow --exclude .git --exclude node_modules --exclude .venv]]

      -- -- 2. Setup 'grep' (Live Grep) to search hidden AND ignored files
      -- opts.grep = opts.grep or {}
      -- opts.grep.rg_opts = "--column --line-number --no-heading --color=always --smart-case --max-columns=4096 --hidden --no-ignore -g '!.git' -g '!node_modules' -g '!.venv'"

      opts.winopts = opts.winopts or {}
      opts.winopts.on_create = function()
        -- paste from system clipboard with Cmd+V in the fzf prompt
        vim.keymap.set(
          "t",
          "<D-v>",
          -- exit prompt insert mode temporarily and feed clipboard text
          '<C-\\><C-N>"+pa',
          { buffer = true }
        )
      end
      return opts
    end,
  },
  {
    "AckslD/nvim-neoclip.lua",
    lazy = true,
    enabled = false,
    dependencies = {
      "ibhagwan/fzf-lua",
      "kkharji/sqlite.lua", -- optional but recommended for persistence
    },
    config = function()
      require("neoclip").setup({
        history = 200,
        enable_persistent_history = true,
      })
    end,
    keys = {
      {
        "<leader>p",
        function()
          -- call neoclip’s fzf-lua integration
          require("neoclip.fzf")()
        end,
        desc = " Clipboard history (fzf with preview)",
      },
    },
  },
}
