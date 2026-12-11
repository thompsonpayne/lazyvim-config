-- Options: "vscode", "kanagawa-dragon", "tokyonight", "ayu-dark"
-- local default_scheme = "tokyonight-moon"
local default_scheme = "kanagawa-wave"
-- local default_scheme = "catppuccin-mocha"
-- local default_scheme = "koda-dark"

return {
  -- lazy.nvim
  {
    "HiPhish/rainbow-delimiters.nvim",
    enabled = false,
  },
  {
    "kungfusheep/mfd.nvim",
    lazy = true,
    config = function()
      require("mfd").setup({
        bright_comments = true, -- increase comment visibility (default: false)
      })
      vim.cmd("colorscheme mfd-lumon")
    end,
  },
  -- Or with configuration
  {
    "projekt0n/github-nvim-theme",
    name = "github-theme",
    lazy = true,
    config = function()
      require("github-theme").setup({})

      vim.cmd("colorscheme github_dark")
    end,
  },
  { "rose-pine/neovim", name = "rose-pine", lazy = true },
  {
    "oskarnurm/koda.nvim",
    lazy = true, -- make sure we load this during startup if it is your main colorscheme
    config = function()
      require("koda").setup({ transparent = true })
      vim.cmd("colorscheme koda")
    end,
  },
  {
    "AlexvZyl/nordic.nvim",
    lazy = true,
    opts = {},
  },
  -- ==========================================================================
  -- 1. VSCODE THEME
  -- ==========================================================================
  {
    "Mofiqul/vscode.nvim",
    lazy = true, -- We let LazyVim load it if it's the active scheme
    opts = {
      style = "dark",
    },
  },
  {
    "rockyzhang24/arctic.nvim",
    branch = "v2",
    dependencies = { "rktjmp/lush.nvim" },
  },
  -- ==========================================================================
  -- 2. KANAGAWA THEME
  -- ==========================================================================
  {
    "rebelot/kanagawa.nvim",
    lazy = true,
    opts = {
      colors = {
        theme = {
          all = {
            ui = {
              -- bg_gutter = "#131314",
            },
          },
        },
      },
      overrides = function(colors)
        return {
          -- Normal = { bg = "#131314" },
          -- NormalFloat = { bg = "#1a1b26" },
          -- WinSeparator = { fg = "#2f3846", bg = "NONE" },
          -- Visual = { bg = "#2f3e76" },
        }
      end,
    },
  },

  -- ==========================================================================
  -- 3. TOKYONIGHT THEME
  -- ==========================================================================
  {
    "folke/tokyonight.nvim",
    lazy = true,
    opts = {
      style = "moon",
      -- on_colors = function(colors)
      --   colors.bg = "#1a1b26"
      -- end,
      -- on_highlights = function(hl)
      --   hl.WinSeparator = { fg = "#2f3846", bg = "NONE" }
      --   hl.Visual = { bg = "#2f3e76" }
      --   return hl
      -- end,
    },
  },

  -- ==========================================================================
  -- 4. AYU THEME
  -- ==========================================================================
  {
    "Shatur/neovim-ayu",
    lazy = true,
    config = function()
      require("ayu").setup({
        mirage = false,
        -- overrides = {
        --   TelescopeSelection = { bg = "#3A506B", fg = "#FFFFFF" },
        --   TelescopeMatching = { fg = "#FFD580", bold = true },
        --   MiniPickPath = { fg = "#9DA5B4" },
        --   LineNr = { fg = "#A0A0A0" },
        --   CursorLineNr = { fg = "#FFD580", bold = true },
        -- },
      })
      -- Note: We removed vim.cmd("colorscheme...") from here
      -- so it doesn't conflict with the logic below.
      vim.api.nvim_set_hl(0, "Visual", { bg = "#3A506B" })
    end,
  },
  {
    "webhooked/kanso.nvim",
    lazy = true,
    opts = {
      foreground = "saturated",
    },
  },
  {
    "scottmckendry/cyberdream.nvim",
    lazy = true,
    opts = {
      variant = "dark", -- use "light" for the light variant. Also accepts "auto" to set dark or light colors based on the current value of `vim.o.background`

      -- Enable transparent background
      -- transparent = false,
    },
  },
  {
    "serhez/teide.nvim",
    lazy = true,
    opts = {
      style = "darker",
    },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = default_scheme,
    },
  },
}
