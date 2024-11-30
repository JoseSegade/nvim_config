local keymap = vim.keymap

local opts = { noremap = true, silent = true }
-- Directory navigation
keymap.set("n", "<leader>m", ":NvimTreeFocus<CR>", opts)
keymap.set("n", "<leader>f", ":NvimTreeToggle<CR>", opts)

-- Pane navigation
keymap.set("n", "<C-h>", "<C-w>h", opts) -- Navigate left
keymap.set("n", "<C-j>", "<C-w>j", opts) -- Navigate left
keymap.set("n", "<C-k>", "<C-w>k", opts) -- Navigate left
keymap.set("n", "<C-l>", "<C-w>l", opts) -- Navigate left

-- Window Management
keymap.set("n", "<leader>sv", ":vsplit<CR>", opts) -- Split Vertically
keymap.set("n", "<leader>sh", ":split<CR>", opts) -- Split Horizontally

-- Indenting
keymap.set("v", "<", "<gv")
keymap.set("v", ">", ">gv")

-- Buffers
keymap.set("n", "<C-x>", ":bd<CR>", opts)

-- In-Editor console
keymap.set("n", "<leader>tv", function() require("nvterm.terminal").new "vertical" end, opts)        -- new terminal vertical
keymap.set("n", "<leader>th", function() require("nvterm.terminal").new "horizontal" end, opts)      -- new terminal horizontal
keymap.set("n", "<leader>ttv", function() require("nvterm.terminal").toggle "vertical" end, opts)
keymap.set("n", "<leader>tth", function() require("nvterm.terminal").toggle "horizontal" end, opts)
keymap.set("t", "<ESC>", "<C-\\><C-n>", opts)
