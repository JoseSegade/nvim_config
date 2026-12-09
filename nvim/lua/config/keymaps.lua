local wk = require("which-key")
local tsbuiltin = require("telescope.builtin")
local term = require("utils.terminal_split")

local keymap = vim.keymap
local opts = { noremap = true, silent = true }

-- indenting
keymap.set("v", "<", "<gv")
keymap.set("v", ">", ">gv")

-- buffers
keymap.set("n", "<c-x>", ":bd<cr>", opts)


keys = {

    { "<c-h>", "<c-w>h", desc = "navigate left pane tab"},
    { "<c-j>", "<c-w>j", desc = "navigate down pane tab"},
    { "<c-k>", "<c-w>k", desc = "navigate up pane tab"},
    { "<c-l>", "<c-w>l", desc = "navigate right pane tab"},

    { "<leader>sv", ":vsplit<cr>", desc = "new vertical split tab"},
    { "<leader>sh", ":split<cr>", desc = "new horizontal split tab"},

    { "<leader>sth", term.toggle_horizontal, desc = "new horizontal split terminal", mode = "n"},
    { "<leader>stv", term.toggle_vertical, desc = "new vertical split terminal", mode = "n"},
    { "<leader>sth", term.toggle_horizontal, desc = "new horizontal split terminal", mode = "t"},
    { "<leader>stv", term.toggle_vertical, desc = "new vertical split terminal", mode = "t"},
    { "<Esc>", "<C-\\><C-n>", desc = "Exit terminal mode", mode = "t"},

    { "<c-h>", "<C-\\><C-n><c-w>h", desc = "navigate left (terminal)", mode = "t"},
    { "<c-j>", "<C-\\><C-n><c-w>j", desc = "navigate down (terminal)", mode = "t"},
    { "<c-k>", "<C-\\><C-n><c-w>k", desc = "navigate up (terminal)", mode = "t"},
    { "<c-l>", "<C-\\><C-n><c-w>l", desc = "navigate right (terminal)", mode = "t"},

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

    -------- html / emmet -------------
    { "<C-e>", "<plug>(emmet-expand-abbr)", desc = "emmet expand abbreviation", { mode = { "i", "n", "v", }}},
    { "<C-e>n", "<plug>(emmet-next-edit-point)", desc = "emmet next edit point", { mode = { "i", "n", }}},
    { "<C-e>N", "<plug>(emmet-prev-edit-point)", desc = "emmet prev edit point", { mode = { "i", "n", }}},
    { "<C-e>u", "<plug>(emmet-update-tag)", desc = "emmet update tag", { mode = { "n", }}},
    { "<C-e>d", "<plug>(emmet-balance-tag-inward)", desc = "emmet balance tag inward", { mode = { "n", "v", }}},
    { "<C-e>D", "<plug>(emmet-balance-tag-outward)", desc = "emmet balance tag outward", { mode = { "n", "v", }}},

    -------- markdown preview -------------
    { "<leader>mdv", ":MarkdownPreview<cr>", desc = "markdown View" },
    { "<leader>mdq", ":MarkdownPreviewStop<cr>", desc = "markdown Preview Stop (quit)" },

    --------- vimtex (LaTeX) ----------------------
    { "<leader>lc", "<Plug>(vimtex-compile)", desc = "latex compile" },
    { "<leader>lv", "<Plug>(vimtex-view)", desc = "latex view" },
    { "<leader>lq", "<Plug>(vimtex-stop)", desc = "latex stop (quit)" },
    { "<leader>lx", "<Plug>(vimtex-clean)", desc = "latex clean files" },
    { "<leader>le", "<Plug>(vimtex-errors)", desc = "latex show errors" },
    { "<leader>lt", "<Plug>(vimtex-toc-open)", desc = "latex Open TOC" },
    { "<leader>lf", "<Plug>(vimtex-forward-search)", desc = "latex Forward Search" },

    --------- color picker -----------------------
    { "<C-c>p", "<Plug>(ccc-insert)", desc = "color picker insert", mode = "i" },
    { "<leader>cp", "<cmd>CccPick<CR>", desc = "color picker", mode = "n" },
}

wk.add(keys)

vim.api.nvim_create_autocmd("TermClose", {
    callback = function(args)
        term.close_on_exit(args.buf)
    end,
})
