require('codecompanion').setup {
  opts = {
    log_level = 'DEBUG',
  },
}

vim.keymap.set('n', '<leader>aa', '<cmd>CodeCompanionActions<cr>', { desc = 'Actions' })
vim.keymap.set('n', '<leader>ac', '<cmd>CodeCompanionChat<cr>', { desc = 'Chat' })
vim.keymap.set('n', '<leader>at', '<cmd>CodeCompanionCLI<cr>', { desc = 'Terminal' })
