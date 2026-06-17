require('mini.tabline').setup()
require('mini.bufremove').setup()

vim.keymap.set('n', '<leader>bh', '<Cmd>bprevious<CR>', { desc = 'Previous (Alt)' })
vim.keymap.set('n', '<leader>bl', '<Cmd>bnext<CR>', { desc = 'Next (Alt)' })
vim.keymap.set('n', '<leader>bq', function() MiniBufremove.delete(0, false) end, { desc = 'Close' })
vim.keymap.set('n', '<leader>bQ', function() MiniBufremove.delete(0, true) end, { desc = 'Force Close' })
vim.keymap.set('n', '<leader>bo', '<Cmd>%bd|e#|bd#<CR>', { desc = 'Close Others' })
