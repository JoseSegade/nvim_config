local keymap = vim.keymap
local M = {}

M.on_attach = function(_client, bufnr)
  local opts = { noremap = true, silent = true, buffer = bufnr }

  keymap.set("n", "<leader>fd", ":Lspsaga finder<CR>", opts)                 -- find definition
  keymap.set("n", "<leader>gd", ":Lspsaga peek_definition<CR>", opts)        -- peek definition
  keymap.set("n", "<leader>gD", ":Lspsaga goto_definition<CR>", opts)        -- go to definition
  keymap.set("n", "<leader>ca", ":Lspsaga code_action<CR>", opts)            -- see available code actions
  keymap.set("n", "<leader>rn", ":Lspsaga rename<CR>", opts)                 -- smart rename
  keymap.set("n", "<leader>D", ":Lspsaga show_line_diagnostics<CR>", opts)   -- show diagnostics for line
  keymap.set("n", "<leader>d", ":Lspsaga show_cursor_diagnostics<CR>", opts) -- show diagnostics for cursor
  keymap.set("n", "<leader>pd", ":Lspsaga diagnostic_jump_prev<CR>", opts)   -- jump to prev diagnostic in buffer
  keymap.set("n", "<leader>nd", ":Lspsaga diagnostic_jump_next<CR>", opts)   -- jump to next diagnostic in buffer
  keymap.set("n", "K", ":Lspsaga hover_doc<CR>", opts)                       -- show documentation for cursor
end

return M
