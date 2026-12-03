-- Minimal Fugitive setup for committing from a Vim buffer.
-- `<leader>gc` is already owned by Neogit, so Fugitive uses its own namespace.
return {
  "tpope/vim-fugitive",
  cmd = {
    "Git",
    "G",
    "Gcommit",
    "Gstatus",
    "Gdiffsplit",
    "Gvdiffsplit",
    "Gread",
    "Gwrite",
    "Ggrep",
    "Gclog",
    "Gedit",
    "Gsplit",
    "Gvsplit",
    "Gtabedit",
    "Gblame",
    "GMove",
    "GRename",
    "GDelete",
    "GRemove",
    "GBrowse",
  },
  keys = {
    { "<leader>gF", "<cmd>Git commit -v<cr>", desc = "Commit (Fugitive)" },
    { "<leader>gA", "<cmd>Git commit --amend -v<cr>", desc = "Amend Commit (Fugitive)" },
  },
}
