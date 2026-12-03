return {
  "nvim-mini/mini.files",
  version = false,
  opts = {
    windows = {
      max_number = 3,
      width_preview = 50,
    },
  },
  config = function(_, opts)
    require("mini.files").setup(opts)

    -- 2. Customize Highlights using Theme Tokens
    -- Wrapping this in an autocommand ensures it survives theme changes in LazyVim
    local function set_mark_highlights()
      -- OPTION A: The standard way (Linking to existing theme groups)
      -- This maps the focused title to your theme's "Directory" color, and unfocused to "Comment" (dimmed)
      vim.api.nvim_set_hl(0, "MiniFilesTitleFocused", { link = "Directory", default = false })
      vim.api.nvim_set_hl(0, "MiniFilesTitle", { link = "Comment", default = false })

      -- OPTION B: The mix-and-match way (Extracting specific hex codes from the active theme)
      -- (Uncomment these lines and comment out Option A if you prefer this method)
      -- local accent = vim.api.nvim_get_hl(0, { name = "Keyword" })
      -- local dim = vim.api.nvim_get_hl(0, { name = "Comment" })
      -- local float_bg = vim.api.nvim_get_hl(0, { name = "NormalFloat" })
      --
      -- vim.api.nvim_set_hl(0, "MiniFilesTitleFocused", { fg = accent.fg, bg = float_bg.bg, bold = true })
      -- vim.api.nvim_set_hl(0, "MiniFilesTitle", { fg = dim.fg, bg = float_bg.bg })
    end

    -- Apply highlights immediately
    set_mark_highlights()

    -- Re-apply highlights whenever the colorscheme changes
    vim.api.nvim_create_autocmd("ColorScheme", {
      pattern = "*",
      callback = set_mark_highlights,
    })

    -- 3. Use Autocommands for Custom Window Borders or Transparency
    vim.api.nvim_create_autocmd("User", {
      pattern = "MiniFilesWindowOpen",
      callback = function(args)
        local win_id = args.data.win_id

        local config = vim.api.nvim_win_get_config(win_id)
        config.border = "double"
        vim.api.nvim_win_set_config(win_id, config)

        vim.wo[win_id].winblend = 10
      end,
    })
  end,
}
