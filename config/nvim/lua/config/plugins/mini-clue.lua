local miniclue = require 'mini.clue'
miniclue.setup {
  window = {
    delay = 10,
  },

  triggers = {
    -- Leader triggers
    { mode = { 'n', 'x' }, keys = '<Leader>' },
    { mode = { 'n', 'x' }, keys = '<LocalLeader>' },

    -- `[` and `]` keys
    { mode = 'n', keys = '[' },
    { mode = 'n', keys = ']' },

    -- Built-in completion
    { mode = 'i', keys = '<C-x>' },

    -- `g` key
    { mode = { 'n', 'x' }, keys = 'g' },

    -- `s` key - mini.surround
    { mode = { 'n', 'x' }, keys = 's' },

    -- Marks
    { mode = { 'n', 'x' }, keys = "'" },
    { mode = { 'n', 'x' }, keys = '`' },

    -- Registers
    { mode = { 'n', 'x' }, keys = '"' },
    { mode = { 'i', 'c' }, keys = '<C-r>' },

    -- Window commands
    { mode = 'n', keys = '<C-w>' },

    -- `z` key
    { mode = { 'n', 'x' }, keys = 'z' },
  },

  clues = {
    -- Enhance this by adding descriptions for <Leader> mapping groups
    miniclue.gen_clues.square_brackets(),
    miniclue.gen_clues.builtin_completion(),
    miniclue.gen_clues.g(),
    miniclue.gen_clues.marks(),
    miniclue.gen_clues.registers { show_contents = true },
    miniclue.gen_clues.windows { submode_resize = true, submode_move = true },
    miniclue.gen_clues.z(),
    { mode = { 'n', 'x' }, keys = 'gr', desc = 'LSP' },
    { mode = { 'n', 'x' }, keys = '<leader>a', desc = 'AI' },
    { mode = 'n', keys = '<leader>b', desc = 'Buffers' },
    { mode = 'n', keys = '<leader>c', desc = 'Change' },
    { mode = 'n', keys = '<leader>g', desc = 'Git' },
    { mode = 'n', keys = '<leader>p', desc = 'Pack' },
    { mode = 'n', keys = '<leader>r', desc = 'Replace' },
    { mode = 'n', keys = '<leader>f', desc = 'Search ' },
    { mode = 'n', keys = '<leader>t', desc = 'Toggles' },
    { mode = 'n', keys = '<leader>T', desc = 'Test' },
  },
}
