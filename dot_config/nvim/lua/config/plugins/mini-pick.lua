require('mini.pick').setup()
require('mini.extra').setup()

vim.ui.select = MiniPick.ui_select

-- Helpers --------------------------------------------------------------

-- Nearest git root from the current buffer, falling back to cwd.
local function project_root(path)
  path = path or vim.api.nvim_buf_get_name(0)
  if path == '' then path = vim.fn.getcwd() end
  return vim.fs.root(path, '.git') or vim.fn.getcwd()
end

-- <C-h> in a files picker: stop, relaunch one directory up.
local function up_dir_mapping()
  return {
    char = '<C-h>',
    func = function()
      local cwd = MiniPick.get_picker_opts().source.cwd or vim.fn.getcwd()
      local parent = vim.fn.fnamemodify(cwd, ':h')
      MiniPick.stop()
      vim.schedule(function() MiniPick.builtin.files({}, { source = { cwd = parent } }) end)
    end,
  }
end

-- Core Pickers (mini.pick native)
vim.keymap.set('n', '<leader>ff', function()
  MiniPick.builtin.files({}, {
    source = { cwd = project_root() },
    mappings = { go_up = up_dir_mapping() },
  })
end, { desc = 'Files (project root)' })
vim.keymap.set('n', '<leader>fF', function()
  local path = vim.fn.input('Path: ', '', 'dir')
  if path ~= '' then
    MiniPick.builtin.files({}, {
      source = { cwd = vim.fn.fnamemodify(path, ':p') },
      mappings = { go_up = up_dir_mapping() },
    })
  end
end, { desc = 'Files in path' })
vim.keymap.set('n', '<leader>fg', '<cmd>Pick grep_live<CR>', { desc = 'Live Grep' })
vim.keymap.set('n', '<leader>fh', '<cmd>Pick help<CR>', { desc = 'Help Tags' })

-- Extra Pickers (provided by mini.extra)
vim.keymap.set('n', '<leader>fk', '<cmd>Pick keymaps<CR>', { desc = 'Keymaps' })
vim.keymap.set('n', '<leader>fd', '<cmd>Pick diagnostic<CR>', { desc = 'Diagnostics' })
vim.keymap.set('n', '<leader>f.', '<cmd>Pick oldfiles<CR>', { desc = 'Recent Files' })
vim.keymap.set('n', '<leader>fc', '<cmd>Pick commands<CR>', { desc = 'Commands' })

-- Buffers and Current File
vim.keymap.set('n', '<leader><leader>', function()
  MiniPick.builtin.files({}, {
    source = { cwd = project_root() },
    mappings = { go_up = up_dir_mapping() },
  })
end, { desc = 'Files (project root)' })
vim.keymap.set('n', '<leader>fb', '<cmd>Pick buffers<CR>', { desc = 'Search Buffers' })
vim.keymap.set(
  { 'n', 'v' },
  '<leader>/',
  '<cmd>Pick buf_lines scope="current"<CR>',
  { desc = 'Fuzzy Search Current Buffer' }
)

-- Custom: Search Neovim Config Files
vim.keymap.set('n', '<leader>fn', function()
  MiniPick.builtin.files { source = { cwd = vim.fn.stdpath 'config' } }
end, { desc = 'Config Files' })
