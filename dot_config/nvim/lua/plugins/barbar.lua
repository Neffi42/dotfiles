return {
  'romgrk/barbar.nvim',
  dependencies = {
    'lewis6991/gitsigns.nvim',
    'nvim-tree/nvim-web-devicons',
  },
  init = function() vim.g.barbar_auto_setup = false end,
  opts = {},
  config = function(_, opts)
    require('barbar').setup(opts)
    local wk = require 'which-key'

    wk.add {
      -- Define Group Labels
      { '<C-b>', group = '[B]uffer' },
      { '<C-b>s', group = '[S]ort-Buffer' },

      -- Navigation
      { '<C-b>h', '<Cmd>BufferPrevious<CR>', desc = 'Previous' },
      { '<C-b>l', '<Cmd>BufferNext<CR>', desc = 'Next' },
      { '<C-b><', '<Cmd>BufferMovePrevious<CR>', desc = 'Move Previous' },
      { '<C-b>>', '<Cmd>BufferMoveNext<CR>', desc = 'Move Next' },

      -- Direct Access (1-9, 0 for last)
      { '<C-b>1', '<Cmd>BufferGoto 1<CR>', desc = 'Buffer 1' },
      { '<C-b>2', '<Cmd>BufferGoto 2<CR>', desc = 'Buffer 2' },
      { '<C-b>3', '<Cmd>BufferGoto 3<CR>', desc = 'Buffer 3' },
      { '<C-b>4', '<Cmd>BufferGoto 4<CR>', desc = 'Buffer 4' },
      { '<C-b>5', '<Cmd>BufferGoto 5<CR>', desc = 'Buffer 5' },
      { '<C-b>6', '<Cmd>BufferGoto 6<CR>', desc = 'Buffer 6' },
      { '<C-b>7', '<Cmd>BufferGoto 7<CR>', desc = 'Buffer 7' },
      { '<C-b>8', '<Cmd>BufferGoto 8<CR>', desc = 'Buffer 8' },
      { '<C-b>9', '<Cmd>BufferGoto 9<CR>', desc = 'Buffer 9' },
      { '<C-b>0', '<Cmd>BufferLast<CR>', desc = 'Last Buffer' },

      -- Management
      { '<C-b>p', '<Cmd>BufferPin<CR>', desc = 'Pin/Unpin' },
      { '<C-b>q', '<Cmd>BufferClose<CR>', desc = 'Close' },
      { '<C-b>o', '<Cmd>BufferCloseAllButCurrentOrPinned<CR>', desc = 'Close Others' },
      { '<C-b>\\', '<Cmd>BufferPick<CR>', desc = 'Pick Mode' },
      { '<C-b>d', '<Cmd>BufferPickDelete<CR>', desc = 'Pick Delete' },

      -- Sorting Sub-group
      { '<C-b>sb', '<Cmd>BufferOrderByBufferNumber<CR>', desc = 'By Number' },
      { '<C-b>sn', '<Cmd>BufferOrderByName<CR>', desc = 'By Name' },
      { '<C-b>sd', '<Cmd>BufferOrderByDirectory<CR>', desc = 'By Directory' },
      { '<C-b>sl', '<Cmd>BufferOrderByLanguage<CR>', desc = 'By Language' },
    }
  end,
}
