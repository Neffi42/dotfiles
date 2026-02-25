return {
  'MagicDuck/grug-far.nvim',
  opts = { headerMaxWidth = 80 },
  keys = {
    {
      '<leader>r',
      function()
        local grug = require 'grug-far'
        grug.open {
          transient = true,
        }
      end,
      mode = { 'n', 'x' },
      desc = 'Search and [R]eplace',
    },
  },
}
