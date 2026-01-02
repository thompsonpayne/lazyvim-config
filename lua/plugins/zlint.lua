-- In lua/plugins/zlint.lua
-- if true then
--   return {}
-- end
local lspconfig = require("lspconfig")
lspconfig.zls.setup({
  settings = {
    zls = {
      enable_build_on_save = true,

      -- Neovim already provides basic syntax highlighting
      -- semantic_tokens = "partial",
    },
  },
})
return {}
-- return {
--   {
--     "mfussenegger/nvim-lint",
--     opts = function(_, opts)
--       -- This adds zlint to the list of linters for Zig files
--       opts.linters_by_ft = opts.linters_by_ft or {}
--       opts.linters_by_ft["zig"] = opts.linters_by_ft["zig"] or {}
--       table.insert(opts.linters_by_ft["zig"], "zlint")
--     end,
--   },
-- }
