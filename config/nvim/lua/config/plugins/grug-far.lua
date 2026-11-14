require('grug-far').setup {
  headerMaxWidth = 80,
}

vim.keymap.set('n', '<leader>rr', function()
  require('grug-far').open { transient = true }
end, { desc = 'Replace Project-wide' })
vim.keymap.set('x', '<leader>rr', function()
  require('grug-far').open { transient = true }
end, { desc = 'Replace Project-wide' })
