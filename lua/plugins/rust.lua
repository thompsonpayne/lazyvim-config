return {
  {
    "mrcjkb/rustaceanvim",
    opts = {
      server = {
        -- `settings` is merged over rustaceanvim's defaults; `default_settings`
        -- would replace the base table. Do NOT force a cargo target here: a
        -- global `wasm32-unknown-unknown` makes rust-analyzer cfg out every
        -- `#[cfg(target_os = "linux")]` module, hiding all real diagnostics.
        -- Scope a target per project from a settings function if needed.
        settings = {
          -- rust-analyzer language server configuration
          ["rust-analyzer"] = {
            procMacro = {
              enable = true,
              attributes = {
                enable = true,
              },
            },
            -- Optional: Disable the annoying "unresolved-proc-macro" diagnostic
            diagnostics = {
              disabled = { "unresolved-proc-macro" },
            },
          },
        },
      },
    },
  },
}
