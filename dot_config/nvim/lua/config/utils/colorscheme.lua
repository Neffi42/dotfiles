local M = {}

M.setup = function(colorscheme)
  local osTheme = os.getenv 'OS_THEME' or 'Dark'
  vim.o.background = string.lower(osTheme)

  colorscheme = colorscheme or 'default'
  vim.cmd.colorscheme(colorscheme)

  vim.keymap.set('n', '<leader>tb', function()
    vim.o.background = vim.o.background == 'dark' and 'light' or 'dark'
    vim.notify('Background set to: ' .. vim.o.background, vim.log.levels.INFO)
  end, { desc = 'Background' })
end

return M
