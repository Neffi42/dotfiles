local osTheme = os.getenv 'OS_THEME' or 'Dark'
local theme = 'gruvbox'

vim.o.background = string.lower(osTheme)
vim.cmd.colorscheme(theme)

vim.keymap.set('n', '<leader>tc', function()
  if vim.o.background == 'dark' then
    vim.o.background = 'light'
  else
    vim.o.background = 'dark'
  end
end, { desc = 'Toggle [C]oloscheme' })
