return {
  {
    "mfussenegger/nvim-jdtls",
    opts = {
      -- The 'jdtls' table here is merged into the final config passed to the server
      jdtls = {
        handlers = {
          ["language/status"] = function(_, _) end, -- Silences "Validating..." status messages
          ["$/progress"] = function(_, _) end, -- Silences progress bars
        },
      },
    },
  },
}
