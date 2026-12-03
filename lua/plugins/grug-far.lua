return {
  "MagicDuck/grug-far.nvim",
  keys = {
    {
      "<leader>sB",
      function()
        -- Safely extract selection & populate the interactive 'Files Filter' row
        require("grug-far").with_visual_selection({
          prefills = {
            filesFilter = vim.fn.expand("%:."),
          },
        })
      end,
      mode = { "x" }, -- Visual mode only
      desc = "Search Selection in Current Buffer",
    },
  },
}
