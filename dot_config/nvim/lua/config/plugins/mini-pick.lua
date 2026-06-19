require('mini.pick').setup()
require('mini.extra').setup()

vim.ui.select = MiniPick.ui_select

-- Core Pickers (mini.pick native)
vim.keymap.set('n', '<leader>sf', '<cmd>Pick files<CR>', { desc = 'Files' })
vim.keymap.set('n', '<leader>sg', '<cmd>Pick grep_live<CR>', { desc = 'Live Grep' })
vim.keymap.set('n', '<leader>sh', '<cmd>Pick help<CR>', { desc = 'Help Tags' })
vim.keymap.set('n', '<leader>sr', '<cmd>Pick resume<CR>', { desc = 'Resume Last Picker' })
vim.keymap.set('n', '<leader>ss', '<cmd>Pick<CR>', { desc = 'Select Picker Registry' })

-- Extra Pickers (provided by mini.extra)
vim.keymap.set('n', '<leader>sk', '<cmd>Pick keymaps<CR>', { desc = 'Keymaps' })
vim.keymap.set('n', '<leader>sd', '<cmd>Pick diagnostic<CR>', { desc = 'Diagnostics' })
vim.keymap.set('n', '<leader>s.', '<cmd>Pick oldfiles<CR>', { desc = 'Recent Files' })
vim.keymap.set('n', '<leader>sc', '<cmd>Pick commands<CR>', { desc = 'Commands' })

-- Buffers and Current File
vim.keymap.set('n', '<leader><leader>', '<cmd>Pick buffers<CR>', { desc = 'Search Buffers' })
vim.keymap.set('n', '<leader>sb', '<cmd>Pick buffers<CR>', { desc = 'Search Buffers (Alt)' })
vim.keymap.set(
  { 'n', 'v' },
  '<leader>/',
  '<cmd>Pick buf_lines scope="current"<CR>',
  { desc = 'Fuzzy Search Current Buffer' }
)

-- Custom: Search Neovim Config Files
vim.keymap.set('n', '<leader>sn', function()
  MiniPick.builtin.files { source = { cwd = vim.fn.stdpath 'config' } }
end, { desc = 'Config Files' })
