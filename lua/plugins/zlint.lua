return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        zls = {
          settings = {
            zls = {
              enable_build_on_save = true,
            },
          },
        },
      },
    },
  },
}
