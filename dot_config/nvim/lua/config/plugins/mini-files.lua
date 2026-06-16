local mini_utils = require 'config.utils.mini'
require('mini.files').setup { content = { filter = mini_utils.filter } }

vim.keymap.set('n', '<leader>e', ':lua if not MiniFiles.close() then MiniFiles.open(vim.api.nvim_buf_get_name(0)) end<CR>', { desc = 'Explore', silent = true })
vim.keymap.set('n', '<leader>E', ':lua if not MiniFiles.close() then MiniFiles.open(nil, false) end<CR>', { desc = 'Explore CWD', silent = true })

vim.api.nvim_create_autocmd('User', {
  pattern = 'MiniFilesBufferCreate',
  callback = function(args)
    local buf_id = args.data.buf_id
    vim.keymap.set('n', '<leader>te', mini_utils.toggle_hidden_files, {
      buffer = buf_id,
      desc = '[E]xplorer Hidden Files',
    })
  end,
})
