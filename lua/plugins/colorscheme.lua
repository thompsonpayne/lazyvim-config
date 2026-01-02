-- Options: "vscode", "kanagawa-dragon", "tokyonight", "ayu-dark"
-- local default_scheme = "kanagawa-dragon"
-- local default_scheme = "cyberdream"
local default_scheme = "tokyonight"
-- local default_scheme = "kanso-zen"

return {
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

  -- ==========================================================================
  -- 2. KANAGAWA THEME
  -- ==========================================================================
  {
    "rebelot/kanagawa.nvim",
    lazy = true,
    opts = {},
  },

  -- ==========================================================================
  -- 3. TOKYONIGHT THEME
  -- ==========================================================================
  {
    "folke/tokyonight.nvim",
    lazy = true,
    opts = {
      style = "night",
      -- on_colors = function(colors)
      --   colors.border = "#5C6370"
      --   -- colors.bg = "#0C0F12"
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
        overrides = {
          TelescopeSelection = { bg = "#3A506B", fg = "#FFFFFF" },
          TelescopeMatching = { fg = "#FFD580", bold = true },
          MiniPickPath = { fg = "#9DA5B4" },
          LineNr = { fg = "#A0A0A0" },
          CursorLineNr = { fg = "#FFD580", bold = true },
        },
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
    "LazyVim/LazyVim",
    opts = {
      colorscheme = default_scheme,
    },
  },
}
