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
      { '<leader>e', ':lua MiniFiles.open(vim.api.nvim_buf_get_name(0))<CR>', desc = '[E]xplore', silent = true },
      { '<leader>E', ':lua MiniFiles.open(nil, false)<CR>', desc = '[E]xplore CWD', silent = true },
    },
  },
}
