local osTheme = os.getenv 'OS_THEME' or 'Dark'
local theme = 'gruvbox'

vim.o.background = string.lower(osTheme)
vim.cmd.colorscheme(theme)
