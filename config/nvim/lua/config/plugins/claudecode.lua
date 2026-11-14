require('claudecode').setup {
  terminal = {
    provider = 'native',
    split_side = 'right',
    split_width_percentage = 0.35,
  },
}

vim.keymap.set('n', '<leader>ac', '<cmd>ClaudeCode<cr>', { desc = 'Toggle Claude' })
vim.keymap.set('n', '<leader>af', '<cmd>ClaudeCodeFocus<cr>', { desc = 'Focus Claude' })
vim.keymap.set('n', '<leader>ar', '<cmd>ClaudeCode --resume<cr>', { desc = 'Resume Claude' })
vim.keymap.set('n', '<leader>aC', '<cmd>ClaudeCode --continue<cr>', { desc = 'Continue Claude' })
vim.keymap.set('n', '<leader>am', '<cmd>ClaudeCodeSelectModel<cr>', { desc = 'Select model' })
vim.keymap.set('n', '<leader>ab', '<cmd>ClaudeCodeAdd %<cr>', { desc = 'Add buffer' })
vim.keymap.set('x', '<leader>as', '<cmd>ClaudeCodeSend<cr>', { desc = 'Send selection' })
vim.keymap.set('n', '<leader>aa', '<cmd>ClaudeCodeDiffAccept<cr>', { desc = 'Accept diff' })
vim.keymap.set('n', '<leader>ad', '<cmd>ClaudeCodeDiffDeny<cr>', { desc = 'Deny diff' })

-- Ctrl+Esc switches focus between the editor and Claude, like the VSCode extension.
-- :ClaudeCodeFocus hides the split when already in it, so jump back instead.
local function toggle_focus()
  if
    vim.api.nvim_get_current_buf() == require('claudecode.terminal').get_active_terminal_bufnr()
  then
    vim.cmd.stopinsert()
    vim.cmd.wincmd 'p'
  else
    vim.cmd 'ClaudeCodeFocus'
  end
end
vim.keymap.set({ 'n', 't' }, '<C-Esc>', toggle_focus, { desc = 'Toggle Claude focus' })

-- Hide the Claude split straight from its terminal
vim.keymap.set('t', '<C-q>', '<cmd>ClaudeCode<cr>', { desc = 'Toggle Claude' })
