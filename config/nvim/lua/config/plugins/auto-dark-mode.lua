require('auto-dark-mode').setup {
  update_interval = 30000,
  set_dark_mode = function()
    vim.o.background = 'dark'
    vim.cmd.colorscheme 'onedark'
  end,
  set_light_mode = function()
    vim.o.background = 'light'
    vim.cmd.colorscheme 'onelight'
  end,
}
