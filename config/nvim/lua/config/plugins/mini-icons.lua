require('mini.icons').setup()
MiniIcons.mock_nvim_web_devicons()

vim.api.nvim_create_autocmd('UIEnter', {
  callback = function()
    vim.schedule(MiniIcons.tweak_lsp_kind)
  end,
  once = true,
})
