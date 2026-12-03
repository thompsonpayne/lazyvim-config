-- ~/.config/nvim/lua/plugins/snacks.lua
return {
  "folke/snacks.nvim",
  opts = {
    image = {
      enabled = true,
    },
    scroll = {
      enabled = false,
    },
    indent = {
      enabled = true,
    },
    animate = {
      -- Animations are nice, but they can add input/UI latency.
      -- Controlled via `vim.g.snacks_animate` (set in `lua/config/options.lua`).
      enabled = false,
      -- If you enable animations, keeping FPS lower helps.
      -- fps = 60,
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
      matcher = {
        fuzzy = true,
        smartcase = true,
        ignorecase = true,
        -- Enable frecency tracking and bonuses
        frecency = true,
        history_bonus = true,
      },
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
            "**/build/*",
            "**/.cache/*",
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
