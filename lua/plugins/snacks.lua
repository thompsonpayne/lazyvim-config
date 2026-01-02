-- ~/.config/nvim/lua/plugins/snacks.lua
return {
  "folke/snacks.nvim",
  opts = {
    scroll = {
      enabled = false,
    },
    indent = {
      enabled = false,
    },
    animate = {
      -- Set animation fps to 120
      -- fps = 120,
      enabled = true,
    },
    lazygit = {
      win = {
        border = "rounded", -- This forces the border to appear
        -- You can also add: style = "lazygit",
      },
    },
    terminal = {
      win = {
        position = "float",
        border = "rounded",
      },
    },
    picker = {
      sources = {
        explorer = {
          auto_close = true,
          layout = {
            preset = "default",
            preview = true,
          },
          hidden = true,
          ignored = true,
          follow = true,
        },
        files = {
          hidden = true,
          ignored = true,
          follow = true,
          exclude = {
            "**/.zig-cache/*",
            "**/.git/*",
            "**/target/*",
            "**/node_modules/*",
            "**/.yarn/cache/*",
            "**/.yarn/releases/*",
            "**/.pnpm-store/*",
          },
        },
      },
    },
  },
}
