-- Useful plugin to show you pending keybinds.
return {
  'folke/which-key.nvim',
  event = 'VimEnter',
  opts = {
    -- delay between pressing a key and opening which-key (milliseconds)
    delay = 0,
    icons = { mappings = vim.g.have_nerd_font },

    -- Document existing key chains
    spec = {
      { '<leader>t', group = '[T]oggle' },
      { '<leader>g', group = 'Git [H]unk' },
      { '<C-w>', group = '[W]indow' },
    },
  },
}
