local wk = require("which-key")
local tsbuiltin = require("telescope.builtin")

local keymap = vim.keymap
local opts = { noremap = true, silent = true }

-- indenting
keymap.set("v", "<", "<gv")
keymap.set("v", ">", ">gv")

-- buffers
keymap.set("n", "<c-x>", ":bd<cr>", opts)


keys = {

    { "<c-h>", "<c-w>h", desc = "navigate left pane tab"}, -- navigate left
    { "<c-j>", "<c-w>j", desc = "navigate down pane tab"}, -- navigate down
    { "<c-k>", "<c-w>k", desc = "navigate up pane tab"}, -- navigate up
    { "<c-l>", "<c-w>l", desc = "navigate right pane tab"}, -- navigate right

    { "<leader>sv", ":vsplit<cr>", desc = "new vertical split tab"}, -- split vertically
    { "<leader>sh", ":split<cr>", desc = "new horizontal split tab"}, -- split horizontally

    ------- telescope ---------
    { "<leader>ff", tsbuiltin.find_files, desc = "telescope find files"}, -- find files
    { "<leader>fg", tsbuiltin.live_grep, desc = "telescope live grep"}, -- live grep
    { "<leader>fb", tsbuiltin.buffers, desc = "telescope buffers"}, -- buffers
    { "<leader>fh", tsbuiltin.help_tags, desc = "telescope help tags"}, -- help tags

    ------- lsp ---------
    { "gd", vim.lsp.buf.definition, desc = "go to definition" },
    { "gr", vim.lsp.buf.references, desc = "find references" },
    { "gi", vim.lsp.buf.implementation, desc = "go to implementation" },
    { "gy", vim.lsp.buf.type_definition, desc = "go to type definition" },
    { "K", vim.lsp.buf.hover, desc = "hover documentation" },
    { "<leader>ca", vim.lsp.buf.code_action, desc = "code action" },
    { "<leader>rn", vim.lsp.buf.rename, desc = "rename symbol" },
    { "<leader>d", vim.diagnostic.open_float, desc = "diagnostics" },
    { "<leader>e", vim.diagnostic.setloclist, desc = "diagnostics location" },
    { "<leader>f", vim.lsp.buf.format, desc = "format document" },
}

wk.add(keys)
