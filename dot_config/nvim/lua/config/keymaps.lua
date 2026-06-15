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
map('n', '<C-s>', '<cmd>w<CR>', { desc = 'Save current buffer' })

-- Quick quit
map('n', '<leader>q', '<cmd>q<CR>', { desc = 'Quit current window' })

-- Clear highlights on search when pressing <Esc> in normal mode
--  See `:help hlsearch`
map('n', '<Esc>', '<cmd>nohlsearch<CR>')

map('n', '<leader>d', vim.diagnostic.setloclist, { desc = 'Diagnostics list' })

-- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
-- for people to discover. Otherwise, you normally need to press <C-\><C-n>, which
-- is not what someone will guess without a bit more experience.
--
-- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
-- or just use <C-\><C-n> to exit terminal mode
map('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- TIP: Disable arrow keys in normal mode
map('n', '<left>', function() vim.notify('Use h to move!!', vim.log.levels.WARN) end, { desc = 'Disable left arrow key' })
map('n', '<right>', function() vim.notify('Use l to move!!', vim.log.levels.WARN) end, { desc = 'Disable right arrow key' })
map('n', '<up>', function() vim.notify('Use k to move!!', vim.log.levels.WARN) end, { desc = 'Disable up arrow key' })
map('n', '<down>', function() vim.notify('Use j to move!!', vim.log.levels.WARN) end, { desc = 'Disable down arrow key' })

-- vim.pack
local pack_utils = require 'config.utils.pack'
map('n', '<leader>pu', pack_utils.update, { desc = 'Update' })
map('n', '<leader>pc', pack_utils.clean, { desc = 'Clean' })

-- Miser
map('n', '<leader>ms', '<Cmd>Miser status<CR>', { desc = 'Status' })
map('n', '<leader>mi', '<Cmd>Miser install<CR>', { desc = 'Install' })

-- Toggles
map('n', '<leader>tc', function()
  vim.o.background = vim.o.background == 'dark' and 'light' or 'dark'
  vim.notify('Background set to: ' .. vim.o.background, vim.log.levels.INFO)
end, { desc = 'Colorscheme' })

map('n', '<leader>tm', function()
  local ok, render_md = pcall(require, 'render-markdown')

  if ok then
    render_md.toggle()
    vim.notify('Render Markdown toggled', vim.log.levels.INFO, { title = 'render-markdown' })
  else
    vim.notify('render-markdown.nvim is not installed or loaded.', vim.log.levels.WARN)
  end
end, { desc = 'Render Markdown' })

-- Windows
map('n', '<leader>w', '<C-w>', { remap = true, desc = 'Windows' })

-- Code
map('n', '<leader>ca', vim.lsp.buf.code_action, { desc = 'Code Action' })
map('v', '<leader>ca', vim.lsp.buf.code_action, { desc = 'Code Action' })
map('n', '<leader>cr', vim.lsp.buf.rename, { desc = 'Rename' })
map('n', '<leader>cR', vim.lsp.buf.references, { desc = 'References' })
map('n', '<leader>ci', vim.lsp.buf.implementation, { desc = 'Implementation' })
map('n', '<leader>ct', vim.lsp.buf.type_definition, { desc = 'Type Definition' })
map('n', '<leader>co', vim.lsp.buf.document_symbol, { desc = 'Document Symbols' })
map('n', '<leader>cs', vim.lsp.buf.signature_help, { desc = 'Signature Help' })
map('n', '<leader>c/', 'gcc', { desc = 'Toggle Comment', remap = true })
map('v', '<leader>c/', 'gc', { desc = 'Toggle Comment', remap = true })
map('n', '<leader>cf', '<Cmd>Miser format<CR>', { desc = 'Format buffer' })

-- Barbar
-- Navigation
map('n', 'H', '<Cmd>BufferPrevious<CR>', { desc = 'Previous' })
map('n', 'L', '<Cmd>BufferNext<CR>', { desc = 'Next' })
map('n', '<leader>bh', '<Cmd>BufferPrevious<CR>', { desc = 'Previous' })
map('n', '<leader>bl', '<Cmd>BufferNext<CR>', { desc = 'Next' })
map('n', '<leader>b<', '<Cmd>BufferMovePrevious<CR>', { desc = 'Move Previous' })
map('n', '<leader>b>', '<Cmd>BufferMoveNext<CR>', { desc = 'Move Next' })

-- Direct Access (1-9, 0 for last)
map('n', '<leader>b1', '<Cmd>BufferGoto 1<CR>', { desc = 'Buffer 1' })
map('n', '<leader>b2', '<Cmd>BufferGoto 2<CR>', { desc = 'Buffer 2' })
map('n', '<leader>b3', '<Cmd>BufferGoto 3<CR>', { desc = 'Buffer 3' })
map('n', '<leader>b4', '<Cmd>BufferGoto 4<CR>', { desc = 'Buffer 4' })
map('n', '<leader>b5', '<Cmd>BufferGoto 5<CR>', { desc = 'Buffer 5' })
map('n', '<leader>b6', '<Cmd>BufferGoto 6<CR>', { desc = 'Buffer 6' })
map('n', '<leader>b7', '<Cmd>BufferGoto 7<CR>', { desc = 'Buffer 7' })
map('n', '<leader>b8', '<Cmd>BufferGoto 8<CR>', { desc = 'Buffer 8' })
map('n', '<leader>b9', '<Cmd>BufferGoto 9<CR>', { desc = 'Buffer 9' })
map('n', '<leader>b0', '<Cmd>BufferLast<CR>', { desc = 'Last Buffer' })

-- Management
map('n', '<leader>bp', '<Cmd>BufferPin<CR>', { desc = 'Pin/Unpin' })
map('n', '<leader>bq', '<Cmd>BufferClose<CR>', { desc = 'Close' })
map('n', '<leader>bo', '<Cmd>BufferCloseAllButCurrentOrPinned<CR>', { desc = 'Close Others' })
map('n', '<leader>be', '<Cmd>BufferPick<CR>', { desc = 'Pick Mode' })
map('n', '<leader>bd', '<Cmd>BufferPickDelete<CR>', { desc = 'Pick Delete' })

-- Sorting Sub-group
map('n', '<leader>bsb', '<Cmd>BufferOrderByBufferNumber<CR>', { desc = 'By Number' })
map('n', '<leader>bsn', '<Cmd>BufferOrderByName<CR>', { desc = 'By Name' })
map('n', '<leader>bsd', '<Cmd>BufferOrderByDirectory<CR>', { desc = 'By Directory' })
map('n', '<leader>bsl', '<Cmd>BufferOrderByLanguage<CR>', { desc = 'By Language' })

-- Telescope
local builtin = require 'telescope.builtin'
map('n', '<leader>sf', builtin.find_files, { desc = 'Files' })
map('n', '<leader>sg', builtin.live_grep, { desc = 'Grep' })
map('n', '<leader>sh', builtin.help_tags, { desc = 'Help' })
map('n', '<leader>sk', builtin.keymaps, { desc = 'Keymaps' })
map('n', '<leader>ss', builtin.builtin, { desc = 'Select Telescope' })
map('n', '<leader>sd', builtin.diagnostics, { desc = 'Diagnostics' })
map('n', '<leader>sr', builtin.resume, { desc = 'Resume' })
map('n', '<leader>s.', builtin.oldfiles, { desc = 'Recent Files' })
map('n', '<leader>sc', builtin.commands, { desc = 'Commands' })
map('n', '<leader><leader>', builtin.buffers, { desc = 'Search buffers' })
map('n', '<leader>sn', function() builtin.find_files { cwd = vim.fn.stdpath 'config' } end, { desc = 'Config Files' })
map(
  'n',
  '<leader>/',
  function() builtin.current_buffer_fuzzy_find(require('telescope.themes').get_dropdown { winblend = 10, previewer = false }) end,
  { desc = 'Fuzzy search buffer' }
)
map(
  'v',
  '<leader>/',
  function() builtin.current_buffer_fuzzy_find(require('telescope.themes').get_dropdown { winblend = 10, previewer = false }) end,
  { desc = 'Fuzzy search buffer' }
)

-- MiniFiles
map('n', '<leader>e', ':lua if not MiniFiles.close() then MiniFiles.open(vim.api.nvim_buf_get_name(0)) end<CR>', { desc = 'Explore', silent = true })
map('n', '<leader>E', ':lua if not MiniFiles.close() then MiniFiles.open(nil, false) end<CR>', { desc = 'Explore CWD', silent = true })

-- Search-Replace
map('n', '<leader>rs', function() require('rip-substitute').sub() end, { desc = 'Quick Substitute (Buffer)' })
map('x', '<leader>rs', function() require('rip-substitute').sub() end, { desc = 'Quick Substitute (Buffer)' })
map('n', '<leader>rr', function() require('grug-far').open { transient = true } end, { desc = 'Replace Project-wide' })
map('x', '<leader>rr', function() require('grug-far').open { transient = true } end, { desc = 'Replace Project-wide' })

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

-- Git keymaps
map('n', '<leader>gl', '<cmd>LazyGit<cr>', { desc = 'LazyGit' })
map('n', '<leader>gs', gitsigns.stage_hunk, { desc = 'Stage Hunk' })
map('v', '<leader>gs', gitsigns.stage_hunk, { desc = 'Stage Hunk' })
map('n', '<leader>gr', gitsigns.reset_hunk, { desc = 'Reset Hunk' })
map('v', '<leader>gr', gitsigns.reset_hunk, { desc = 'Reset Hunk' })
map('n', '<leader>gS', gitsigns.stage_buffer, { desc = 'Stage Buffer' })
map('n', '<leader>gR', gitsigns.reset_buffer, { desc = 'Reset Buffer' })
map('n', '<leader>gp', gitsigns.preview_hunk, { desc = 'Preview Hunk' })
map('n', '<leader>gi', gitsigns.preview_hunk_inline, { desc = 'Preview Hunk Inline' })
map('n', '<leader>gb', function() gitsigns.blame_line { full = true } end, { desc = 'Blame Line' })
map('n', '<leader>gd', gitsigns.diffthis, { desc = 'Diff This' })
map('n', '<leader>gD', function() gitsigns.diffthis '~' end, { desc = 'Diff This (~)' })
map('n', '<leader>gq', gitsigns.setqflist, { desc = 'Send to QF' })
map('n', '<leader>gQ', function() gitsigns.setqflist 'all' end, { desc = 'Send all to QF' })
map('n', '<leader>tb', gitsigns.toggle_current_line_blame, { desc = 'Blame' })
map('n', '<leader>tw', gitsigns.toggle_word_diff, { desc = 'Word Diff' })

-- CodeCompanion
map('n', '<leader>aa', '<cmd>CodeCompanionActions<cr>', { desc = 'Actions' })
map('n', '<leader>ac', '<cmd>CodeCompanionChat<cr>', { desc = 'Chat' })
map('n', '<leader>at', '<cmd>CodeCompanionCLI<cr>', { desc = 'Terminal' })
