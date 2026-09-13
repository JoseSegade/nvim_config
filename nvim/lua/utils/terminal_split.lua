local M = {}

M._state = {
  horizontal = { buf = nil, win = nil },
  vertical   = { buf = nil, win = nil },
  float      = { buf = nil, win = nil },
}

---@param buf integer
local function ensure_terminal(buf)
  if vim.b[buf].term_started ~= true then
    vim.fn.termopen(vim.o.shell)
    vim.b[buf].term_started = true
  end
end

---@param key string
---@return integer
local function get_buf(key)
  local st = M._state[key]
  if not st.buf or not vim.api.nvim_buf_is_valid(st.buf) then
    st.buf = vim.api.nvim_create_buf(false, true)
    vim.bo[st.buf].bufhidden = 'hide'
  end
  return st.buf
end

---@param opts? { height?: integer }
function M.toggle_horizontal(opts)
  opts = opts or {}
  local st = M._state.horizontal

  if st.win and vim.api.nvim_win_is_valid(st.win) then
    vim.api.nvim_win_hide(st.win)
    return
  end

  local buf = get_buf('horizontal')
  vim.cmd('botright split')
  st.win = vim.api.nvim_get_current_win()
  vim.api.nvim_win_set_buf(st.win, buf)
  vim.api.nvim_win_set_height(st.win, opts.height or 15)

  ensure_terminal(buf)
  vim.cmd('startinsert')
end

---@param opts? { width?: integer }
function M.toggle_vertical(opts)
  opts = opts or {}
  local st = M._state.vertical

  if st.win and vim.api.nvim_win_is_valid(st.win) then
    vim.api.nvim_win_hide(st.win)
    return
  end

  local buf = get_buf('vertical')
  vim.cmd('botright vsplit')
  st.win = vim.api.nvim_get_current_win()
  vim.api.nvim_win_set_buf(st.win, buf)
  vim.api.nvim_win_set_width(st.win, opts.width or 60)

  ensure_terminal(buf)
  vim.cmd('startinsert')
end

---@param buf integer
function M.close_on_exit(buf)
  local win = vim.fn.bufwinid(buf)
  if win ~= -1 then
    vim.api.nvim_win_hide(win)
  end
end

return M
