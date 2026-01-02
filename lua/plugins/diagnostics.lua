return {
  {
    "rachartier/tiny-inline-diagnostic.nvim",
    -- event = "Lazy",
    priority = 1000,
    opts = {
      options = {
        multilines = {
          enabled = true,
        },
      },
    },
  },
  {
    "neovim/nvim-lspconfig",
    opts = { diagnostics = { virtual_text = false } },
  },
}
