-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
vim.api.nvim_set_keymap("i", "jk", "<Esc>", { noremap = false })
-- reliable plain API mapping
vim.api.nvim_set_keymap("t", "<Esc>", [[<C-\><C-n>]], { noremap = false })

-- Copy the current buffer's path (relative to cwd) to the clipboard
vim.keymap.set("n", "<leader>cp", function()
  local path = vim.fn.expand("%:.")
  if path == "" then
    vim.notify("Current buffer has no file path", vim.log.levels.WARN)
    return
  end
  vim.fn.setreg(vim.fn.has("clipboard") == 1 and "+" or "*", path)
  vim.notify("Copied: " .. path, vim.log.levels.INFO)
end, { desc = "Copy Relative Path" })

-- Copy the selected line range as file path and line number for AI context
vim.keymap.set("v", "<leader>cy", function()
  local start_line, end_line = vim.fn.line("v"), vim.fn.line(".")
  if start_line > end_line then
    start_line, end_line = end_line, start_line
  end
  local path = vim.fn.expand("%:.") or ""
  if path == "" then
    path = "[No Name]"
  end
  local range = start_line == end_line and tostring(start_line) or (start_line .. "-" .. end_line)
  local text = string.format("%s:%s", path, range)
  -- setreg("+") alone does not update the unnamed register, which paste plugins
  -- read, so set both the system clipboard and the unnamed register.
  vim.fn.setreg("+", text)
  vim.fn.setreg('"', text)
  vim.cmd("normal! \27")
  vim.notify("Copied " .. text, vim.log.levels.INFO)
end, { desc = "Copy Selection Line Reference for AI" })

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
