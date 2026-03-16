return {
  'nvim-telescope/telescope.nvim',
  dependencies = {
    'nvim-lua/plenary.nvim',
    { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    'nvim-telescope/telescope-ui-select.nvim',
  },
  enabled = true,
  event = 'VimEnter',
  opts = {
    extensions = {
      ['ui-select'] = { require('telescope.themes').get_dropdown() },
    },
  },
  config = function(_, opts)
    local telescope = require 'telescope'

    telescope.setup(opts)
    pcall(telescope.load_extension, 'fzf')
    pcall(telescope.load_extension, 'ui-select')
    pcall(telescope.load_extension, 'fidget')
  end,
}
