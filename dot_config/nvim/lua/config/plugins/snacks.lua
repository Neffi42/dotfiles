require('snacks').setup {
  bigfile = { enabled = true },
  gitbrowse = { what = 'permalink' },
  image = { enabled = true },
  lazygit = { enabled = true },
}

vim.keymap.set('n', '<leader>gl', function()
  Snacks.lazygit()
end, { desc = 'LazyGit' })
vim.keymap.set({ 'n', 'x' }, '<leader>go', function()
  Snacks.gitbrowse()
end, { desc = 'Open in browser' })
