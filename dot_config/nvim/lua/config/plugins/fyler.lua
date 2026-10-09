local fyler = require 'fyler'

fyler.setup {
  kind = 'split_left_most',
  -- Don't `:tcd` into whatever directory the explorer is browsing
  follow_root_dir = false,
  extensions = {
    git = { enabled = true },
    watcher = { enabled = true },
  },
  integrations = { icon = 'mini_icons' },
  mappings = {
    n = {
      -- Close the explorer once a file is opened
      ['<CR>'] = {
        action = 'select',
        args = { pick = true, close = true },
        desc = 'Open with window picker',
      },
      ['<2-LeftMouse>'] = {
        action = 'select',
        args = { pick = true, close = true },
        desc = 'Open with window picker',
      },
      ['<leader>te'] = {
        action = 'toggle_ui',
        args = { 'hidden_items' },
        desc = '[E]xplorer Hidden Files',
      },
    },
  },
  ui = {
    hidden_items = {
      switches = { 'dotfiles' },
      -- Lua patterns matched against the full path
      patterns = {
        '%.uid$',
        '%.import$',
        '/godot[^/]*%.tmp$',
      },
    },
  },
}

vim.keymap.set('n', '<leader>e', function()
  fyler.toggle()
end, { desc = 'Explore' })
vim.keymap.set('n', '<leader>E', function()
  fyler.toggle { root_path = vim.fn.expand '%:p:h' }
end, { desc = 'Explore File Dir' })
