require('gitsigns').setup {
  signs = {
    add = { text = '+' },
    change = { text = '~' },
    delete = { text = '_' },
    topdelete = { text = '‾' },
    changedelete = { text = '~' },
  },
  -- VSCodium-like inline blame on the cursor line
  current_line_blame = true,
  current_line_blame_opts = { delay = 500, ignore_whitespace = true },
  current_line_blame_formatter = '<summary>, <author> (<author_time:%R>)',
  on_attach = function(bufnr)
    local gitsigns = require 'gitsigns'

    local function map(mode, l, r, desc)
      vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
    end

    map('n', '<leader>gj', gitsigns.next_hunk, 'Next hunk')
    map('n', '<leader>gk', gitsigns.prev_hunk, 'Prev hunk')

    map('n', '<leader>gs', gitsigns.stage_hunk, 'Stage hunk')
    map('v', '<leader>gs', function()
      gitsigns.stage_hunk { vim.fn.line '.', vim.fn.line 'v' }
    end, 'Stage hunk')
    map('n', '<leader>gr', gitsigns.reset_hunk, 'Reset hunk')
    map('v', '<leader>gr', function()
      gitsigns.reset_hunk { vim.fn.line '.', vim.fn.line 'v' }
    end, 'Reset hunk')
    map('n', '<leader>gu', gitsigns.undo_stage_hunk, 'Undo stage hunk')
    map('n', '<leader>gS', gitsigns.stage_buffer, 'Stage buffer')
    map('n', '<leader>gR', gitsigns.reset_buffer, 'Reset buffer')
    map('n', '<leader>gp', gitsigns.preview_hunk, 'Preview hunk')
    map('n', '<leader>gb', function()
      gitsigns.blame_line { full = true }
    end, 'Blame line')
    map('n', '<leader>gt', gitsigns.toggle_current_line_blame, 'Toggle line blame')
    map('n', '<leader>gB', gitsigns.blame, 'Blame file')
    map('n', '<leader>gd', gitsigns.diffthis, 'Diff this')
    map('n', '<leader>gD', function()
      gitsigns.diffthis '~'
    end, 'Diff this ~')

    map({ 'o', 'x' }, 'ih', gitsigns.select_hunk, 'Select hunk')
  end,
}
