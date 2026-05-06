-- [[ Basic Autocommands ]]
--  See `:help lua-guide-autocommands`

vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  callback = function()
    vim.hl.on_yank {
      higroup = 'Visual',
      timeout = 200,
    }
  end,
})

vim.api.nvim_create_autocmd('BufReadPost', {
  desc = 'Restore cursor position',
  callback = function()
    local mark = vim.api.nvim_buf_get_mark(0, '"')
    local lcount = vim.api.nvim_buf_line_count(0)
    if mark[1] > 0 and mark[1] <= lcount then pcall(vim.api.nvim_win_set_cursor, 0, mark) end
  end,
})

vim.api.nvim_create_autocmd('VimResized', {
  desc = 'Resize splits on window resize',
  callback = function() vim.cmd 'tabdo wincmd =' end,
})

vim.api.nvim_create_autocmd('User', {
  pattern = 'MiniFilesBufferCreate',
  callback = function(args)
    local mini_utils = require 'config.utils.mini'
    local buf_id = args.data.buf_id
    vim.keymap.set('n', '<leader>te', mini_utils.toggle_hidden_files, {
      buffer = buf_id,
      desc = '[E]xplorer Hidden Files',
    })
  end,
})

vim.api.nvim_create_autocmd('BufWritePre', {
  pattern = '*',
  callback = function()
    MiniTrailspace.trim()
    MiniTrailspace.trim_last_lines()
  end,
})

vim.api.nvim_create_autocmd('FileType', {
  pattern = 'dashboard',
  callback = function() vim.b.minitrailspace_disable = true end,
})
