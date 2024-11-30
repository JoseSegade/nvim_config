local keymap = vim.keymap
local M = {}

local opts = { noremap = true, silent = true }
M.keys = {
  keymap.set("n", "<leader>fk", ":Telescope keymaps<CR>", opts),
  keymap.set("n", "<leader>ch", ":Telescope keymaps<CR>", opts),
  keymap.set("n", "<leader>fh", ":Telescope help_tags<CR>", opts),
  keymap.set("n", "<leader>ff", ":Telescope find_files<CR>", opts),
  keymap.set("n", "<leader>fa", ":Telescope <CR>", opts),
  keymap.set("n", "<leader>fg", ":Telescope live_grep<CR>", opts),
  keymap.set("n", "<leader>fb", ":Telescope buffers<CR>", opts)
}

return M
