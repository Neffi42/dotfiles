local darkTheme = 'catppuccin-mocha'
local lightTheme = 'catppuccin-latte'

vim.keymap.set('n', '<leader>tc', function()
  if vim.g.colors_name == darkTheme then
    vim.cmd.colorscheme(lightTheme)
  else
    vim.cmd.colorscheme(darkTheme)
  end
end, { desc = 'Toggle [C]oloscheme' })

vim.cmd.colorscheme(darkTheme)
