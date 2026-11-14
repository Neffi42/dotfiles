require('codediff').setup {
  keymaps = {
    -- Defaults clash with the <leader>b (Buffers) group and fyler's <leader>e,
    -- and <leader>h* hunk maps differ from gitsigns': keep it all under <leader>g
    view = {
      toggle_explorer = '<leader>ge',
      focus_explorer = '<leader>gE',
      stage_hunk = '<leader>gs',
      unstage_hunk = '<leader>gu',
      discard_hunk = '<leader>gr',
    },
  },
}

-- Base of the current branch: upstream for fork workflows, origin otherwise.
local function base_ref()
  local refs = {
    'upstream/HEAD',
    'upstream/master',
    'upstream/main',
    'origin/HEAD',
    'origin/master',
    'origin/main',
  }
  for _, ref in ipairs(refs) do
    local res = vim
      .system({ 'git', 'rev-parse', '--abbrev-ref', '--verify', '--quiet', ref }, { text = true })
      :wait()
    if res.code == 0 then
      return vim.trim(res.stdout)
    end
  end
end

-- Target picked with <leader>gM, remembered per branch in the repo's git config
-- (branch.<name>.codediffBase). Nil on detached HEAD.
local function saved_base_key()
  local res = vim.system({ 'git', 'branch', '--show-current' }, { text = true }):wait()
  local branch = vim.trim(res.stdout or '')
  if res.code == 0 and branch ~= '' then
    return 'branch.' .. branch .. '.codediffBase'
  end
end

local function saved_base()
  local key = saved_base_key()
  if not key then
    return
  end
  local res = vim.system({ 'git', 'config', '--get', key }, { text = true }):wait()
  if res.code == 0 then
    return vim.trim(res.stdout)
  end
end

-- input() completion: local and remote branches containing the typed text
function _G.codediff_complete_refs(arg_lead)
  local res = vim
    .system({
      'git',
      'for-each-ref',
      '--format=%(if)%(symref)%(then)%(else)%(refname:short)%(end)',
      'refs/heads',
      'refs/remotes',
    }, { text = true })
    :wait()
  return vim.tbl_filter(function(ref)
    return ref ~= '' and ref:find(arg_lead, 1, true) ~= nil
  end, vim.split(res.stdout or '', '\n'))
end

vim.keymap.set('n', '<leader>gv', '<cmd>CodeDiff<cr>', { desc = 'Changes explorer' })
vim.keymap.set('n', '<leader>gm', function()
  local ref = saved_base() or base_ref()
  if not ref then
    vim.notify('codediff: no upstream/origin default branch found', vim.log.levels.WARN)
    return
  end
  vim.cmd('CodeDiff ' .. ref .. '...')
end, { desc = 'Diff vs merge-base (branch changes)' })
-- Same, against a chosen target branch (e.g. upstream/v3.7 for a backport), remembered for gm
vim.keymap.set('n', '<leader>gM', function()
  vim.ui.input({
    prompt = 'Base branch: ',
    default = saved_base() or base_ref(),
    completion = 'customlist,v:lua.codediff_complete_refs',
  }, function(ref)
    if not ref or ref == '' then
      return
    end
    local ok = vim.system({ 'git', 'rev-parse', '--verify', '--quiet', ref }):wait().code == 0
    if not ok then
      vim.notify('codediff: unknown ref ' .. ref, vim.log.levels.WARN)
      return
    end
    local key = saved_base_key()
    if key then
      vim.system({ 'git', 'config', key, ref }):wait()
    end
    vim.cmd('CodeDiff ' .. ref .. '...')
  end)
end, { desc = 'Diff vs merge-base of branch...' })
vim.keymap.set('n', '<leader>gP', function()
  local pr = vim.fn.input 'PR #: '
  if pr == '' then
    return
  end
  local remotes = vim.system({ 'git', 'remote' }, { text = true }):wait().stdout or ''
  local remote = remotes:match '%f[%w]upstream%f[%W]' and ' --remote upstream' or ''
  vim.cmd('CodeDiff pr ' .. pr .. remote)
end, { desc = 'Review PR' })
vim.keymap.set('n', '<leader>gh', '<cmd>CodeDiff history %<cr>', { desc = 'File history' })
vim.keymap.set('x', '<leader>gh', ":'<,'>CodeDiff history<cr>", { desc = 'Range history' })
vim.keymap.set('n', '<leader>gH', '<cmd>CodeDiff history<cr>', { desc = 'Repo history' })
