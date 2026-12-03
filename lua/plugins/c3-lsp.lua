return {
  "ManuLinares/nvim-c3",
  lazy = true,
  build = function()
    require("c3").update()
  end, -- (Optional) Auto-update binaries
  opts = {
    formatter = {
      format_on_save = true,
    },
  },
}
