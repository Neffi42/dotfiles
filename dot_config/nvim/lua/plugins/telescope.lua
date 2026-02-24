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
    local builtin = require 'telescope.builtin'
    local wk = require 'which-key'

    telescope.setup(opts)
    pcall(telescope.load_extension, 'fzf')
    pcall(telescope.load_extension, 'ui-select')
    pcall(telescope.load_extension, 'fidget')

    wk.add {
      { '<leader>s', group = '[S]earch', mode = { 'n', 'v' } },
      { '<leader>sf', builtin.find_files, desc = 'Files' },
      { '<leader>sg', builtin.live_grep, desc = 'Grep' },
      { '<leader>sh', builtin.help_tags, desc = 'Help' },
      { '<leader>sk', builtin.keymaps, desc = 'Keymaps' },
      { '<leader>ss', builtin.builtin, desc = 'Select Telescope' },
      { '<leader>sd', builtin.diagnostics, desc = 'Diagnostics' },
      { '<leader>sr', builtin.resume, desc = 'Resume' },
      { '<leader>s.', builtin.oldfiles, desc = 'Recent Files' },
      { '<leader>sc', builtin.commands, desc = 'Commands' },
      { '<leader><leader>', builtin.buffers, desc = 'Buffers' },
      { '<leader>sn', function() builtin.find_files { cwd = vim.fn.stdpath 'config' } end, desc = 'Config Files' },
      {
        '<leader>/',
        function() builtin.current_buffer_fuzzy_find(require('telescope.themes').get_dropdown { winblend = 10, previewer = false }) end,
        desc = 'Fuzzy search buffer',
      },
    }

    -- LSP Specific Mappings (remains in the autocmd)
    vim.api.nvim_create_autocmd('LspAttach', {
      callback = function(event)
        wk.add {
          { 'gr', group = 'goto/references' },
          { 'grr', builtin.lsp_references, buffer = event.buf, desc = 'References' },
          { 'gri', builtin.lsp_implementations, buffer = event.buf, desc = 'Implementation' },
          { 'grd', builtin.lsp_definitions, buffer = event.buf, desc = 'Definition' },
          { 'grt', builtin.lsp_type_definitions, buffer = event.buf, desc = 'Type Definition' },
        }
      end,
    })
  end,
}
