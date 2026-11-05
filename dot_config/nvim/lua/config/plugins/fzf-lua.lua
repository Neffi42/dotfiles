local fzf = require 'fzf-lua'

fzf.setup {}
fzf.register_ui_select()

-- Helpers --------------------------------------------------------------

-- Nearest git root from the current buffer, falling back to cwd.
local function project_root(path)
  path = path or vim.api.nvim_buf_get_name(0)
  if path == '' then
    path = vim.fn.getcwd()
  end
  return vim.fs.root(path, '.git') or vim.fn.getcwd()
end

-- <C-g> in a files picker: relaunch in place, one directory up.
local function up_dir(_, o)
  local parent = vim.fn.fnamemodify(o.cwd or o._cwd or vim.fn.getcwd(), ':h')
  o.__call_fn(vim.tbl_deep_extend('keep', { resume = true, cwd = parent }, o.__call_opts or {}))
end
local up_dir_action = { fn = up_dir, reuse = true, header = false }

-- Core Pickers
vim.keymap.set('n', '<leader>ff', function()
  fzf.files { cwd = project_root(), actions = { ['ctrl-g'] = up_dir_action } }
end, { desc = 'Files (project root)' })
vim.keymap.set('n', '<leader>fF', function()
  local path = vim.fn.input('Path: ', '', 'dir')
  if path ~= '' then
    fzf.files { cwd = vim.fn.fnamemodify(path, ':p'), actions = { ['ctrl-g'] = up_dir_action } }
  end
end, { desc = 'Files in path' })
vim.keymap.set('n', '<leader>fg', fzf.live_grep, { desc = 'Live Grep' })
vim.keymap.set('n', '<leader>fh', fzf.helptags, { desc = 'Help Tags' })

-- Extra Pickers
vim.keymap.set('n', '<leader>fk', fzf.keymaps, { desc = 'Keymaps' })
vim.keymap.set('n', '<leader>fd', fzf.diagnostics_workspace, { desc = 'Diagnostics' })
vim.keymap.set('n', '<leader>f.', fzf.oldfiles, { desc = 'Recent Files' })
vim.keymap.set('n', '<leader>fc', fzf.commands, { desc = 'Commands' })

-- Buffers and Current File
vim.keymap.set('n', '<leader><leader>', function()
  fzf.files { cwd = project_root(), actions = { ['ctrl-g'] = up_dir_action } }
end, { desc = 'Files (project root)' })
vim.keymap.set('n', '<leader>fb', fzf.buffers, { desc = 'Search Buffers' })
vim.keymap.set({ 'n', 'v' }, '<leader>/', fzf.blines, { desc = 'Fuzzy Search Current Buffer' })

-- Custom: Search Neovim Config Files
vim.keymap.set('n', '<leader>fn', function()
  fzf.files { cwd = vim.fn.stdpath 'config', actions = { ['ctrl-g'] = up_dir_action } }
end, { desc = 'Config Files' })

-- New: Git
vim.keymap.set('n', '<leader>fs', fzf.git_status, { desc = 'Git Status' })
vim.keymap.set('n', '<leader>fL', fzf.git_commits, { desc = 'Git Log (repo)' })

-- New: resume the last picker with its query/selection intact
vim.keymap.set('n', '<leader>fr', fzf.resume, { desc = 'Resume Last Picker' })

-- New: LSP (overrides Neovim's built-in default LSP mappings with fzf-lua's UI)
vim.keymap.set('n', 'grd', fzf.lsp_definitions, { desc = 'LSP Definitions' })
vim.keymap.set('n', 'grD', fzf.lsp_declarations, { desc = 'LSP Declarations' })
vim.keymap.set('n', 'grr', fzf.lsp_references, { desc = 'LSP References' })
vim.keymap.set('n', 'grc', fzf.lsp_incoming_calls, { desc = 'LSP Incoming Calls' })
vim.keymap.set('n', 'gri', fzf.lsp_implementations, { desc = 'LSP Implementations' })
vim.keymap.set('n', 'grt', fzf.lsp_typedefs, { desc = 'LSP Type Definitions' })
vim.keymap.set('n', 'gO', fzf.lsp_document_symbols, { desc = 'LSP Document Symbols' })
vim.keymap.set('n', '<leader>fS', fzf.lsp_workspace_symbols, { desc = 'LSP Workspace Symbols' })
