require('hardtime').setup { enabled = false }

vim.keymap.set('n', '<leader>th', '<Cmd>Hardtime toggle<CR>', { desc = 'Hardtime' })
