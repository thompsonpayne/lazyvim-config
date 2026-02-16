return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        biome = {
          -- Explicitly set the command to fix "not installed" issue
          -- when cmd is resolved as a function by upstream configs
          cmd = { "biome", "lsp-proxy" },
        },
      },
    },
  },
}
