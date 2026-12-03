return {
  {
    "mfussenegger/nvim-jdtls",
    opts = {
      -- These top-level settings are passed directly to jdtls as LSP settings
      settings = {
        java = {
          format = {
            settings = {
              url = "file://" .. vim.fn.expand("~/eclipse-formatter.xml"),
              profile = "Default",
            },
          },
        },
      },

      -- The 'jdtls' table is merged/override, keep handlers here
      jdtls = {
        handlers = {
          ["language/status"] = function(_, _) end, -- Silences "Validating..." status messages
          ["$/progress"] = function(_, _) end, -- Silences progress bars
        },
      },
    },
  },
}
