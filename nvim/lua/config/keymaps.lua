local keymap = vim.keymap

local opts = { noremap = true, silent = true }

local function mapkey(mode, lhs, rhs, desc)
    keymap.set(mode, lhs, rhs, opts)

    require("which-key").register({
        [lhs] = { rhs, desc }
    }, 
    { mode = mode }
    )
end


-- Pane navigation
mapkey("n", "<C-h>", "<C-w>h", "Navigate left pane tab") -- Navigate left
mapkey("n", "<C-j>", "<C-w>j", "Navigate down pane tab") -- Navigate down
mapkey("n", "<C-k>", "<C-w>k", "Navigate up pane tab") -- Navigate up
mapkey("n", "<C-l>", "<C-w>l", "Navigate right pane tab") -- Navigate right

-- Window Management
mapkey("n", "<leader>sv", ":vsplit<CR>", "New vertical split tab") -- Split Vertically
mapkey("n", "<leader>sh", ":split<CR>", "New horizontal split tab") -- Split Horizontally

-- Indenting
keymap.set("v", "<", "<gv")
keymap.set("v", ">", ">gv")

-- Buffers
keymap.set("n", "<C-x>", ":bd<CR>", opts)

