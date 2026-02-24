-- [[ Basic Keymaps ]]
--  See `:help vim.keymap.set()`

-- <leader>f - Find (telescope/fzf)
-- <leader>g - Git
-- <leader>t - Test/Terminal
-- <leader>d - Debug
-- <leader>c - Code actions
-- <leader>w - Window/workspace
-- <leader>b - Buffers
-- <leader>s - Search/Session
-- <leader>x - Diagnostics/Trouble

local map = vim.keymap.set

-- Quick save
map('n', '<C-s>', '<cmd>w<CR>', { desc = '[S]ave current buffer' })

-- Quick quit
map('n', '<leader>q', '<cmd>q<CR>', { desc = '[Q]uit current window' })

-- Clear highlights on search when pressing <Esc> in normal mode
--  See `:help hlsearch`
map('n', '<Esc>', '<cmd>nohlsearch<CR>')

map('n', '<leader>Q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })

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
