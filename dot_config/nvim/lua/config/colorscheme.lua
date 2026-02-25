local darkTheme = 'catppuccin-mocha'
local lightTheme = 'catppuccin-latte'
local osTheme = os.getenv 'OS_THEME' or 'Dark'

vim.cmd.colorscheme((osTheme == 'Light') and lightTheme or darkTheme)

vim.keymap.set('n', '<leader>tc', function()
  if vim.g.colors_name == darkTheme then
    vim.cmd.colorscheme(lightTheme)
  else
    vim.cmd.colorscheme(darkTheme)
  end
end, { desc = 'Toggle [C]oloscheme' })
