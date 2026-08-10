require('mini.pick').setup()
require('mini.extra').setup()

vim.ui.select = MiniPick.ui_select

-- Core Pickers (mini.pick native)
vim.keymap.set('n', '<leader>ff', '<cmd>Pick files<CR>', { desc = 'Files (CWD)' })
vim.keymap.set('n', '<leader>fF', function()
  local path = vim.fn.input('Path: ', '', 'dir')
  if path ~= '' then
    MiniPick.builtin.files({}, { source = { cwd = vim.fn.fnamemodify(path, ':p') } })
  end
end, { desc = 'Files in path' })
vim.keymap.set('n', '<leader>fg', '<cmd>Pick grep_live<CR>', { desc = 'Live Grep' })
vim.keymap.set('n', '<leader>fh', '<cmd>Pick help<CR>', { desc = 'Help Tags' })

-- Extra Pickers (provided by mini.extra)
vim.keymap.set('n', '<leader>fk', '<cmd>Pick keymaps<CR>', { desc = 'Keymaps' })
vim.keymap.set('n', '<leader>fd', '<cmd>Pick diagnostic<CR>', { desc = 'Diagnostics' })
vim.keymap.set('n', '<leader>f.', '<cmd>Pick oldfiles<CR>', { desc = 'Recent Files' })
vim.keymap.set('n', '<leader>fc', '<cmd>Pick commands<CR>', { desc = 'Commands' })

-- Buffers and Current File
vim.keymap.set('n', '<leader><leader>', '<cmd>Pick buffers<CR>', { desc = 'Search Buffers' })
vim.keymap.set('n', '<leader>fb', '<cmd>Pick buffers<CR>', { desc = 'Search Buffers (Alt)' })
vim.keymap.set(
  { 'n', 'v' },
  '<leader>/',
  '<cmd>Pick buf_lines scope="current"<CR>',
  { desc = 'Fuzzy Search Current Buffer' }
)

-- Custom: Search Neovim Config Files
vim.keymap.set('n', '<leader>fn', function()
  MiniPick.builtin.files { source = { cwd = vim.fn.stdpath 'config' } }
end, { desc = 'Config Files' })
