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

-- <C-a> in the worktrees picker: create <repo>.worktrees/<branch> next to the main worktree.
local function worktree_add(selected, o)
  local branch = (selected[1] or o.last_query or ''):match '[^%*%+%s]+'
  if not branch then
    vim.notify('Branch name cannot be empty, use prompt for input.', vim.log.levels.WARN)
    return
  end
  local cwd = o.cwd or vim.uv.cwd()
  local git = function(args)
    return vim.system(vim.list_extend({ 'git' }, args), { cwd = cwd, text = true }):wait()
  end
  -- Common dir is <main worktree>/.git, also when called from a linked worktree.
  local common = git { 'rev-parse', '--path-format=absolute', '--git-common-dir' }
  if common.code ~= 0 then
    vim.notify('Not a git repository: ' .. cwd, vim.log.levels.ERROR)
    return
  end
  local root = vim.fs.dirname(vim.trim(common.stdout))
  local path = vim.fs.joinpath(vim.fs.dirname(root), vim.fs.basename(root) .. '.worktrees', branch)
  local exists = git({ 'show-ref', '--verify', '--quiet', 'refs/heads/' .. branch }).code == 0
  local res =
    git(exists and { 'worktree', 'add', path, branch } or { 'worktree', 'add', '-b', branch, path })
  if res.code ~= 0 then
    vim.notify('git worktree add failed: ' .. vim.trim(res.stderr), vim.log.levels.ERROR)
  else
    vim.notify(("Created worktree '%s' at '%s'"):format(branch, path))
  end
end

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
vim.keymap.set('n', '<leader>gw', function()
  fzf.git_worktrees {
    actions = {
      ['ctrl-a'] = { fn = worktree_add, field_index = '{q}', reload = true },
      -- Open in a new tab with a tab-local cwd.
      ['ctrl-t'] = function(selected, o)
        vim.cmd.tabnew()
        fzf.actions.git_worktree_cd(selected, vim.tbl_extend('force', o, { scope = 'tab' }))
      end,
    },
  }
end, { desc = 'Git Worktrees' })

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
