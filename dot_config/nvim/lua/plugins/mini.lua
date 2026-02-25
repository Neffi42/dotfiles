-- Collection of various small independent plugins/modules
return {
  {
    'nvim-mini/mini.nvim',
    dependencies = {
      'nvim-tree/nvim-web-devicons',
    },
    config = function()
      require('mini.ai').setup { n_lines = 500 }
      require('mini.surround').setup()
      require('mini.files').setup()
    end,
    keys = {
      { '<leader>e', ':lua MiniFiles.open()<CR>', desc = 'MiniFiles open', silent = true },
    },
  },
}
