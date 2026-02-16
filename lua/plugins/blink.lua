return {
  {
    "saghen/blink.cmp",
    -- optional: provides snippets for the snippet source
    dependencies = { "rafamadriz/friendly-snippets" },

    opts = {
      -- 'default' (recommended) for mappings similar to built-in completions (C-y to accept)
      -- 'super-tab' for mappings similar to vscode (tab to accept)
      -- 'enter' for enter to accept
      -- 'none' for no mappings
      --
      -- All presets have the following mappings:
      -- C-space: Open menu or open docs if already open
      -- C-n/C-p or Up/Down: Select next/previous item
      -- C-e: Hide menu
      -- C-k: Toggle signature help (if signature.enabled = true)
      --
      -- See :h blink-cmp-config-keymap for defining your own keymap

      appearance = {
        -- 'mono' (default) for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
        -- Adjusts spacing to ensure icons are aligned
        nerd_font_variant = "mono",
      },

      completion = {
        menu = { border = "rounded" },
        documentation = { window = { border = "rounded" } },

        ghost_text = { enabled = false },
      },

      fuzzy = { implementation = "prefer_rust_with_warning" },
      signature = { window = { border = "rounded" } },

      cmdline = {
        keymap = { preset = "inherit" },
        completion = { menu = { auto_show = true } },
      },

      -- Configure LSP as a source
      keymap = { preset = "enter" },
    },
  },
  -- {
  --   "saghen/blink.indent",
  --   --- @module 'blink.indent'
  --   --- @type blink.indent.Config
  --   -- opts = {},
  -- },
}
