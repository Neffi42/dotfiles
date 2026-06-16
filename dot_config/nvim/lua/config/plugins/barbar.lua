-- Navigation
vim.keymap.set('n', 'H', '<Cmd>BufferPrevious<CR>', { desc = 'Previous' })
vim.keymap.set('n', 'L', '<Cmd>BufferNext<CR>', { desc = 'Next' })
vim.keymap.set('n', '<leader>bh', '<Cmd>BufferPrevious<CR>', { desc = 'Previous' })
vim.keymap.set('n', '<leader>bl', '<Cmd>BufferNext<CR>', { desc = 'Next' })
vim.keymap.set('n', '<leader>b<', '<Cmd>BufferMovePrevious<CR>', { desc = 'Move Previous' })
vim.keymap.set('n', '<leader>b>', '<Cmd>BufferMoveNext<CR>', { desc = 'Move Next' })

-- Direct Access (1-9, 0 for last)
vim.keymap.set('n', '<leader>b1', '<Cmd>BufferGoto 1<CR>', { desc = 'Buffer 1' })
vim.keymap.set('n', '<leader>b2', '<Cmd>BufferGoto 2<CR>', { desc = 'Buffer 2' })
vim.keymap.set('n', '<leader>b3', '<Cmd>BufferGoto 3<CR>', { desc = 'Buffer 3' })
vim.keymap.set('n', '<leader>b4', '<Cmd>BufferGoto 4<CR>', { desc = 'Buffer 4' })
vim.keymap.set('n', '<leader>b5', '<Cmd>BufferGoto 5<CR>', { desc = 'Buffer 5' })
vim.keymap.set('n', '<leader>b6', '<Cmd>BufferGoto 6<CR>', { desc = 'Buffer 6' })
vim.keymap.set('n', '<leader>b7', '<Cmd>BufferGoto 7<CR>', { desc = 'Buffer 7' })
vim.keymap.set('n', '<leader>b8', '<Cmd>BufferGoto 8<CR>', { desc = 'Buffer 8' })
vim.keymap.set('n', '<leader>b9', '<Cmd>BufferGoto 9<CR>', { desc = 'Buffer 9' })
vim.keymap.set('n', '<leader>b0', '<Cmd>BufferLast<CR>', { desc = 'Last Buffer' })

-- Management
vim.keymap.set('n', '<leader>bp', '<Cmd>BufferPin<CR>', { desc = 'Pin/Unpin' })
vim.keymap.set('n', '<leader>bq', '<Cmd>BufferClose<CR>', { desc = 'Close' })
vim.keymap.set('n', '<leader>bo', '<Cmd>BufferCloseAllButCurrentOrPinned<CR>', { desc = 'Close Others' })
vim.keymap.set('n', '<leader>be', '<Cmd>BufferPick<CR>', { desc = 'Pick Mode' })
vim.keymap.set('n', '<leader>bd', '<Cmd>BufferPickDelete<CR>', { desc = 'Pick Delete' })

-- Sorting Sub-group
vim.keymap.set('n', '<leader>bsb', '<Cmd>BufferOrderByBufferNumber<CR>', { desc = 'By Number' })
vim.keymap.set('n', '<leader>bsn', '<Cmd>BufferOrderByName<CR>', { desc = 'By Name' })
vim.keymap.set('n', '<leader>bsd', '<Cmd>BufferOrderByDirectory<CR>', { desc = 'By Directory' })
vim.keymap.set('n', '<leader>bsl', '<Cmd>BufferOrderByLanguage<CR>', { desc = 'By Language' })
