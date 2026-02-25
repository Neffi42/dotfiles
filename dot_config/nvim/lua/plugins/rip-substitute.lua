return {
  'chrisgrieser/nvim-rip-substitute',
  cmd = 'RipSubstitute',
  opts = {},
  keys = {
    {
      '<leader>r',
      function() require('rip-substitute').sub() end,
      mode = { 'n', 'x' },
      desc = ' [R]ip substitute',
    },
  },
}
