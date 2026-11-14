require('mini.notify').setup()

vim.keymap.set('n', '<leader>bn', MiniNotify.show_history, { desc = 'Notification history' })
