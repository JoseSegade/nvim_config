local wk = require("which-key")

local keymap = vim.keymap

local opts = { noremap = true, silent = true }

-- Indenting
keymap.set("v", "<", "<gv")
keymap.set("v", ">", ">gv")

-- Buffers
keymap.set("n", "<C-x>", ":bd<CR>", opts)

keys = {

    { "<C-h>", "<C-w>h", desc = "Navigate left pane tab"}, -- Navigate left
    { "<C-j>", "<C-w>j", desc = "Navigate down pane tab"}, -- Navigate down
    { "<C-k>", "<C-w>k", desc = "Navigate up pane tab"}, -- Navigate up
    { "<C-l>", "<C-w>l", desc = "Navigate right pane tab"}, -- Navigate right

    { "<leader>sv", ":vsplit<CR>", desc = "New vertical split tab"}, -- Split Vertically
    { "<leader>sh", ":split<CR>", desc = "New horizontal split tab"}, -- Split Horizontally
}
wk.add(keys)



