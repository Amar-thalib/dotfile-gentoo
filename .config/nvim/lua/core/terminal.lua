-- Ctrl+\ buka/tutup terminal di bawah, di folder file yang sedang dibuka
local bufs, win = {}, nil -- satu terminal per folder

local function current_dir()
  local path = vim.api.nvim_buf_get_name(0)

  -- kalau kursor di Neo-tree, pakai item yang sedang disorot
  if vim.bo.filetype == 'neo-tree' then
    local state = require('neo-tree.sources.manager').get_state_for_window()
    local node = state and state.tree and state.tree:get_node()
    path = node and node.path or ''
  end

  if vim.fn.isdirectory(path) == 1 then
    return path
  end
  local dir = path ~= '' and vim.fn.fnamemodify(path, ':p:h') or ''
  return vim.fn.isdirectory(dir) == 1 and dir or vim.fn.getcwd()
end

local function toggle()
  if win and vim.api.nvim_win_is_valid(win) then
    -- gagal kalau terminal satu-satunya window
    if not pcall(vim.api.nvim_win_hide, win) then
      vim.cmd 'enew'
    end
    win = nil
    return
  end

  local dir = current_dir()
  vim.cmd 'botright 12split'
  win = vim.api.nvim_get_current_win()

  if bufs[dir] and vim.api.nvim_buf_is_valid(bufs[dir]) then
    vim.api.nvim_win_set_buf(win, bufs[dir])
  else
    vim.cmd 'enew'
    vim.fn.jobstart({ vim.o.shell }, { term = true, cwd = dir })
    bufs[dir] = vim.api.nvim_get_current_buf()
    vim.bo[bufs[dir]].buflisted = false
  end

  vim.cmd 'startinsert'
end

vim.keymap.set({ 'n', 't' }, [[<C-\>]], toggle, { silent = true, desc = 'Toggle terminal bawah' })
vim.keymap.set('t', '<Esc><Esc>', [[<C-\><C-n>]], { silent = true, desc = 'Keluar mode terminal' })
