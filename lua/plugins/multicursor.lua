return {
  "jake-stewart/multicursor.nvim",
  branch = "1.0",
  event = "VeryLazy",
  config = function()
    local mc = require("multicursor-nvim")
    mc.setup()

    local set = vim.keymap.set

    -- gl: add a cursor on the next match of the word/selection (Zed: cmd+d)
    set({ "n", "v" }, "gl", function()
      mc.matchAddCursor(1)
    end, { desc = "Add cursor on next match" })

    -- ga: add a cursor on every match in the buffer (Zed: cmd+shift+l)
    set({ "n", "v" }, "ga", mc.matchAllAddCursors, { desc = "Add cursor on all matches" })

    -- Keys that only exist while multiple cursors are active
    mc.addKeymapLayer(function(layerSet)
      layerSet("n", "<Esc>", function()
        if not mc.cursorsEnabled() then
          mc.enableCursors()
        else
          mc.clearCursors()
        end
      end, { desc = "Clear cursors" })

      layerSet({ "n", "v" }, "gX", mc.deleteCursor, { desc = "Delete cursor" })
    end)
  end,
}
