local telescope = require 'telescope'
telescope.setup {
  extensions = {
    ['ui-select'] = {
      require('telescope.themes').get_dropdown(),
    },
  },
}
pcall(telescope.load_extension, 'fzf')
pcall(telescope.load_extension, 'ui-select')

local builtin = require 'telescope.builtin'
vim.keymap.set('n', '<leader>sf', builtin.find_files, { desc = 'Files' })
vim.keymap.set('n', '<leader>sg', builtin.live_grep, { desc = 'Grep' })
vim.keymap.set('n', '<leader>sh', builtin.help_tags, { desc = 'Help' })
vim.keymap.set('n', '<leader>sk', builtin.keymaps, { desc = 'Keymaps' })
vim.keymap.set('n', '<leader>ss', builtin.builtin, { desc = 'Select Telescope' })
vim.keymap.set('n', '<leader>sd', builtin.diagnostics, { desc = 'Diagnostics' })
vim.keymap.set('n', '<leader>sr', builtin.resume, { desc = 'Resume' })
vim.keymap.set('n', '<leader>s.', builtin.oldfiles, { desc = 'Recent Files' })
vim.keymap.set('n', '<leader>sc', builtin.commands, { desc = 'Commands' })
vim.keymap.set('n', '<leader><leader>', builtin.buffers, { desc = 'Search buffers' })
vim.keymap.set('n', '<leader>sn', function() builtin.find_files { cwd = vim.fn.stdpath 'config' } end, { desc = 'Config Files' })
vim.keymap.set(
  'n',
  '<leader>/',
  function() builtin.current_buffer_fuzzy_find(require('telescope.themes').get_dropdown { winblend = 10, previewer = false }) end,
  { desc = 'Fuzzy search buffer' }
)
vim.keymap.set(
  'v',
  '<leader>/',
  function() builtin.current_buffer_fuzzy_find(require('telescope.themes').get_dropdown { winblend = 10, previewer = false }) end,
  { desc = 'Fuzzy search buffer' }
)
pcall(telescope.load_extension, 'fidget')
