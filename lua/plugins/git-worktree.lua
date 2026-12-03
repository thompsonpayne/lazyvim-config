return {
  "ThePrimeagen/git-worktree.nvim",
  lazy = true,
  dependencies = {
    "nvim-telescope/telescope.nvim",
  },
  config = function()
    local git_worktree = require("git-worktree")
    git_worktree.setup()
    require("telescope").load_extension("git_worktree")

    -- Auto-restart LSP when switching to a new worktree
    git_worktree.on_tree_change(function(op, metadata)
      if op == git_worktree.Operations.Switch then
        vim.schedule(function()
          vim.cmd("silent! LspRestart")
        end)
      end
    end)

    -- Open worktrees via Telescope finder
    vim.keymap.set("n", "<leader>gW", function()
      require("telescope").extensions.git_worktree.git_worktrees()
    end, { desc = "List Worktrees" })

    vim.keymap.set("n", "<leader>gC", function()
      require("telescope").extensions.git_worktree.create_git_worktree()
    end, { desc = "Create Worktree" })
  end,
}
