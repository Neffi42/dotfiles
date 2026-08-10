vim.keymap.set('n', '<C-s>', '<cmd>w<CR>', { desc = 'Save buffer' })
vim.keymap.set('n', '<leader>q', '<cmd>q<CR>', { desc = 'Quit window' })
vim.keymap.set('n', '<leader>d', vim.diagnostic.setloclist, { desc = 'Diagnostics list' })
vim.keymap.set('n', '<leader>w', '<C-w>', { remap = true, desc = 'Windows' })
vim.keymap.set('n', '<leader>g', 'g', { remap = true, desc = 'g' })
vim.keymap.set('n', 'H', '<Cmd>bprevious<CR>', { desc = 'Previous buffer' })
vim.keymap.set('n', 'L', '<Cmd>bnext<CR>', { desc = 'Next buffer' })
vim.keymap.set('n', '<leader>cd', ':cd ', { desc = 'Change directory (tab to complete)' })

-- Disable recording
vim.keymap.set('n', 'q', '<Nop>', { noremap = true })

-- Clear highlights on search when pressing <Esc> in normal mode
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

vim.keymap.set('n', '<left>', function()
  vim.notify('Use h to move!!', vim.log.levels.WARN)
end, { desc = 'Disable left arrow key' })
vim.keymap.set('n', '<right>', function()
  vim.notify('Use l to move!!', vim.log.levels.WARN)
end, { desc = 'Disable right arrow key' })
vim.keymap.set('n', '<up>', function()
  vim.notify('Use k to move!!', vim.log.levels.WARN)
end, { desc = 'Disable up arrow key' })
vim.keymap.set('n', '<down>', function()
  vim.notify('Use j to move!!', vim.log.levels.WARN)
end, { desc = 'Disable down arrow key' })
