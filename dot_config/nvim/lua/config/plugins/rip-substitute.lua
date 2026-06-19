require('rip-substitute').setup()

vim.keymap.set('n', '<leader>rs', function()
  require('rip-substitute').sub()
end, { desc = 'Quick Substitute (Buffer)' })
vim.keymap.set('x', '<leader>rs', function()
  require('rip-substitute').sub()
end, { desc = 'Quick Substitute (Buffer)' })
