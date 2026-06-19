require('mini.completion').setup()

local imap_expr = function(lhs, rhs)
  vim.keymap.set('i', lhs, rhs, { expr = true })
end

imap_expr('<Tab>', [[pumvisible() ? "\<C-n>" : "\<Tab>"]])
imap_expr('<S-Tab>', [[pumvisible() ? "\<C-p>" : "\<S-Tab>"]])

vim.api.nvim_create_autocmd('FileType', {
  pattern = 'codecompanion',
  callback = function()
    vim.b.minicompletion_config = {
      fallback_action = '<C-x><C-o>',
    }
  end,
})
