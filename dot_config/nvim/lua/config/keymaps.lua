-- [[ Keymaps ]]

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

local map = vim.keymap.set

map('n', '<C-s>', '<cmd>w<CR>', { desc = 'Save current buffer' })
map('n', '<leader>q', '<cmd>q<CR>', { desc = 'Quit current window' })
map('n', '<leader>d', vim.diagnostic.setloclist, { desc = 'Diagnostics list' })

-- Clear highlights on search when pressing <Esc> in normal mode
--  See `:help hlsearch`
map('n', '<Esc>', '<cmd>nohlsearch<CR>')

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

-- Open LazyGit
map('n', '<leader>gl', '<cmd>LazyGit<cr>', { desc = 'LazyGit' })
