-- [[ Keymaps ]]

-- [[ Unmap overlapping keymaps ]]
local function unmap(mode, keymaps)
  for _, keymap in ipairs(keymaps) do
    pcall(function() vim.keymap.del(mode, keymap) end)
  end
end

unmap('n', { 'gra', 'gri', 'grn', 'grr', 'grt', 'gO' })
unmap('v', { 'gra' })

local function disable_keys(mode, keys)
  for _, key in ipairs(keys) do
    vim.keymap.set(mode, key, '<Nop>', { noremap = true })
  end
end

disable_keys('n', { 'q' })

-- [[ Basic barebone keymaps ]]
local map = vim.keymap.set

-- Quick save
map('n', '<C-s>', '<cmd>w<CR>', { desc = '[S]ave current buffer' })

-- Quick quit
map('n', '<leader>q', '<cmd>q<CR>', { desc = '[Q]uit current window' })

-- Clear highlights on search when pressing <Esc> in normal mode
--  See `:help hlsearch`
map('n', '<Esc>', '<cmd>nohlsearch<CR>')

map('n', '<leader>d', vim.diagnostic.setloclist, { desc = '[D]iagnostics list' })

-- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
-- for people to discover. Otherwise, you normally need to press <C-\><C-n>, which
-- is not what someone will guess without a bit more experience.
--
-- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
-- or just use <C-\><C-n> to exit terminal mode
map('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- TIP: Disable arrow keys in normal mode
map('n', '<left>', '<cmd>echo "Use h to move!!"<CR>')
map('n', '<right>', '<cmd>echo "Use l to move!!"<CR>')
map('n', '<up>', '<cmd>echo "Use k to move!!"<CR>')
map('n', '<down>', '<cmd>echo "Use j to move!!"<CR>')

-- [[ Which-key config ]]
local wk = require 'which-key'

-- vim.pack
local pack_utils = require 'utils.pack'
wk.add {
  { '<leader>p', group = '[P]ack' },
  { '<leader>pu', pack_utils.update, desc = '[U]pdate' },
  { '<leader>pc', pack_utils.clean, desc = '[C]lean' },
  { '<leader>pr', pack_utils.restore, desc = '[R]estore' },
}

-- Miser
wk.add {
  { '<leader>m', group = '[M]iser' },
  { '<leader>ms', '<Cmd>Miser status<CR>', desc = '[S]tatus]' },
}

-- Toggles
wk.add {
  { '<leader>t', group = '[T]oggle' },
  {
    '<leader>tc',
    function()
      vim.o.background = vim.o.background == 'dark' and 'light' or 'dark'
      vim.notify('Background set to: ' .. vim.o.background, vim.log.levels.INFO)
    end,
    desc = '[C]olorscheme',
  },
  {
    '<leader>tm',
    function()
      local ok, render_md = pcall(require, 'render-markdown')

      if ok then
        render_md.toggle()
        vim.notify('Render Markdown toggled', vim.log.levels.INFO, { title = 'render-markdown' })
      else
        vim.notify('render-markdown.nvim is not installed or loaded.', vim.log.levels.WARN)
      end
    end,
    desc = 'Render [M]arkdown',
  },
}

-- Code
wk.add {
  { '<leader>c', group = '[C]ode' },
  { '<leader>ca', vim.lsp.buf.code_action, desc = 'Code Action', mode = { 'n', 'v' } },
  { '<leader>cr', vim.lsp.buf.rename, desc = 'Rename' },
  { '<leader>cf', vim.lsp.buf.references, desc = 'References' },
  { '<leader>ci', vim.lsp.buf.implementation, desc = 'Implementation' },
  { '<leader>ct', vim.lsp.buf.type_definition, desc = 'Type Definition' },
  { '<leader>co', vim.lsp.buf.document_symbol, desc = 'Document Symbols' },
  { '<leader>cs', vim.lsp.buf.signature_help, desc = 'Signature Help' },
  { '<leader>c/', 'gcc', desc = 'Toggle Comment', mode = 'n', remap = true },
  { '<leader>c/', 'gc', desc = 'Toggle Comment', mode = 'v', remap = true },
}

-- Windows
wk.add {
  { '<C-w>', group = '[W]indow' },
}

-- Barbar
wk.add {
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
  { '<C-b>e', '<Cmd>BufferPick<CR>', desc = 'Pick Mode' },
  { '<C-b>d', '<Cmd>BufferPickDelete<CR>', desc = 'Pick Delete' },

  -- Sorting Sub-group
  { '<C-b>sb', '<Cmd>BufferOrderByBufferNumber<CR>', desc = 'By Number' },
  { '<C-b>sn', '<Cmd>BufferOrderByName<CR>', desc = 'By Name' },
  { '<C-b>sd', '<Cmd>BufferOrderByDirectory<CR>', desc = 'By Directory' },
  { '<C-b>sl', '<Cmd>BufferOrderByLanguage<CR>', desc = 'By Language' },
}

-- Telescope
local builtin = require 'telescope.builtin'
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

-- MiniFiles
wk.add {
  { '<leader>e', ':lua if not MiniFiles.close() then MiniFiles.open(vim.api.nvim_buf_get_name(0)) end<CR>', desc = '[E]xplore', silent = true },
  { '<leader>E', ':lua if not MiniFiles.close() then MiniFiles.open(nil, false) end<CR>', desc = '[E]xplore CWD', silent = true },
}

-- Conform
wk.add {
  {
    '<leader>f',
    function() require('conform').format { async = true } end,
    desc = '[F]ormat buffer',
  },
  {
    '<leader>tf',
    function()
      vim.g.format_on_save = not vim.g.format_on_save
      if vim.g.format_on_save then
        vim.notify('Format-on-save enabled globally', 'info')
      else
        vim.notify('Format-on-save disabled globally', 'info')
      end
    end,
    desc = '[F]ormat-on-save',
  },
}

-- Search-Replace
wk.add {
  { '<leader>r', group = '[R]eplace', mode = { 'n', 'x' } },
  {
    '<leader>rs',
    function() require('rip-substitute').sub() end,
    desc = 'Quick [S]ubstitute (Buffer)',
  },
  {
    '<leader>rr',
    function() require('grug-far').open { transient = true } end,
    desc = '[R]eplace Project-wide',
  },
}

-- Git
local gitsigns = require 'gitsigns'

-- Smart navigation: jumps to the next hunk (or next change if in diff mode)
vim.keymap.set('n', ']h', function()
  if vim.wo.diff then
    vim.cmd.normal { ']c', bang = true }
  else
    gitsigns.nav_hunk 'next'
  end
end, { desc = 'Next Hunk' })

-- Smart navigation: jumps to the previous hunk (or previous change if in diff mode)
vim.keymap.set('n', '[h', function()
  if vim.wo.diff then
    vim.cmd.normal { '[c', bang = true }
  else
    gitsigns.nav_hunk 'prev'
  end
end, { desc = 'Prev Hunk' })

-- Hunk text-object: allows actions like 'dih' (delete hunk) or 'vih' (select hunk)
vim.keymap.set({ 'o', 'x' }, 'ih', ':<C-U>Gitsigns select_hunk<CR>', { desc = 'Git Hunk' })

wk.add {
  { '<leader>g', group = 'Git' },
  { '<leader>gl', '<cmd>LazyGit<cr>', desc = 'LazyGit' },
  { '<leader>gs', gitsigns.stage_hunk, desc = 'Stage Hunk', mode = { 'n', 'v' } },
  { '<leader>gr', gitsigns.reset_hunk, desc = 'Reset Hunk', mode = { 'n', 'v' } },
  { '<leader>gS', gitsigns.stage_buffer, desc = 'Stage Buffer' },
  { '<leader>gR', gitsigns.reset_buffer, desc = 'Reset Buffer' },
  { '<leader>gp', gitsigns.preview_hunk, desc = 'Preview Hunk' },
  { '<leader>gi', gitsigns.preview_hunk_inline, desc = 'Preview Hunk Inline' },
  { '<leader>gb', function() gitsigns.blame_line { full = true } end, desc = 'Blame Line' },
  { '<leader>gd', gitsigns.diffthis, desc = 'Diff This' },
  { '<leader>gD', function() gitsigns.diffthis '~' end, desc = 'Diff This (~)' },
  { '<leader>gq', gitsigns.setqflist, desc = 'Send to QF' },
  { '<leader>gQ', function() gitsigns.setqflist 'all' end, desc = 'Send all to QF' },

  -- Toggles
  { '<leader>tb', gitsigns.toggle_current_line_blame, desc = 'Git [B]lame' },
  { '<leader>tw', gitsigns.toggle_word_diff, desc = 'Git [W]ord Diff' },
}

-- CodeCompanion
wk.add {
  { '<leader>a', group = '[A]I' },
  { '<leader>aa', '<cmd>CodeCompanionActions<cr>', desc = '[A]ctions' },
  { '<leader>ac', '<cmd>CodeCompanionChat<cr>', desc = '[C]hat' },
  { '<leader>at', '<cmd>CodeCompanionCLI<cr>', desc = '[T]erminal' },
}
