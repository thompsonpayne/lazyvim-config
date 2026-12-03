-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
vim.api.nvim_set_keymap("i", "jk", "<Esc>", { noremap = false })
-- reliable plain API mapping
vim.api.nvim_set_keymap("t", "<Esc>", [[<C-\><C-n>]], { noremap = false })

-- Copy relative path using <leader>cp
vim.keymap.set("n", "<leader>cp", function()
  -- ":." forces the path to be relative to Neovim's working directory
  local path = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(0), ":.")
  vim.fn.setreg("+", path)
  vim.notify("Copied relative path: " .. path)
end, { desc = "Copy relative path" })

-- Fix 'gf' inside snacks_terminal to handle absolute paths with line:column counts
vim.api.nvim_create_autocmd("FileType", {
  pattern = "snacks_terminal",
  callback = function()
    vim.keymap.set("n", "gf", function()
      -- Grab the whole block under the cursor
      local cword = vim.fn.expand("<cWORD>")

      -- Regex to isolate file path, line, and column
      local path, line = cword:match("^([^:]+):(%d+)")

      -- Fallback if there are no line/column suffixes appended
      if not path then
        path = cword
      end

      -- Clean up trailing punctuation if any remains
      path = path:gsub("['\"]", "")

      -- Check if file is readable
      if vim.fn.filereadable(path) == 1 then
        -- Hide the active snacks terminal panel
        Snacks.terminal.get():hide()

        -- Open file and jump to line safely
        vim.schedule(function()
          vim.cmd("edit " .. path)
          if line then
            vim.cmd(line) -- Jump to the exact error line
          end
        end)
      else
        vim.notify("File not found or unreadable: " .. path, vim.log.levels.WARN)
      end
    end, { buffer = true, desc = "Go to file with line jump" })
  end,
})
