-- if true then
--   return {}
-- end
return {
  {
    "stevearc/conform.nvim",
    cmd = { "ConformInfo" },
    opts = {
      formatters_by_ft = {
        ["liquid"] = { "prettierd" },
        -- you might also want to format HTML inside .liquid or other related types:
        ["html"] = { "prettierd" },

        templ = { "templ" },

        -- Use clang-format instead of clangd LSP for C/C++
        c = { "clang-format" },
        cpp = { "clang-format" },

        -- Add explicit JSON formatting - use jq for pure JSON, prettier for JSONC
        javascript = { "biome-check" },
        css = { "biome-check" },
        typescript = { "biome-check" },
        javascriptreact = { "biome-check" },
        typescriptreact = { "biome-check" },
        json = { "biome-check" },
        jsonc = { "biome-check" },
        vue = { "prettierd" },
        svelte = { "prettierd" },

        java = { "google-java-format" },
      },
      formatters = {
        -- jq for JSON formatting
        jq = {
          command = "jq",
          args = { "." },
          stdin = true,
        },
        -- override or specify how prettier should be invoked
        prettier = {
          -- Use npx to access prettier since it's not in direct PATH
          command = "npx",
          args = { "prettier", "--stdin-filepath", "$FILENAME" },
        },

        -- Configuration for clang-format
        ["clang-format"] = {
          command = "clang-format",
          args = { "--assume-filename", "$FILENAME" },
          stdin = true,
        },
      },
    },
  },
}
