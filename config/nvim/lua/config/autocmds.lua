vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  callback = function()
    vim.hl.on_yank {
      higroup = 'Visual',
      timeout = 200,
    }
  end,
})

vim.api.nvim_create_autocmd('BufReadPost', {
  desc = 'Restore cursor position',
  callback = function()
    local mark = vim.api.nvim_buf_get_mark(0, '"')
    local lcount = vim.api.nvim_buf_line_count(0)
    if mark[1] > 0 and mark[1] <= lcount then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

vim.api.nvim_create_autocmd({ 'FocusLost', 'BufLeave', 'WinLeave' }, {
  desc = 'Auto-save on focus change, like VSCode files.autoSave = onFocusChange',
  -- Without nested, BufWritePre/Post (format on save, gitsigns) don't fire
  nested = true,
  callback = function(args)
    local bufs = args.event == 'FocusLost' and vim.api.nvim_list_bufs() or { args.buf }
    for _, buf in ipairs(bufs) do
      local bo = vim.bo[buf]
      -- Real files only: claudecode's proposed-diff buffer is acwrite, writing it accepts the diff
      if
        bo.modified
        and bo.buftype == ''
        and bo.modifiable
        and not bo.readonly
        and vim.api.nvim_buf_get_name(buf) ~= ''
      then
        vim.api.nvim_buf_call(buf, function()
          vim.cmd 'silent! update'
        end)
      end
    end
  end,
})

vim.api.nvim_create_autocmd({ 'FocusGained', 'BufEnter', 'TermLeave', 'CursorHold' }, {
  desc = 'Reload files changed on disk (e.g. by Claude)',
  callback = function()
    if vim.fn.getcmdwintype() == '' then
      vim.cmd 'checktime'
    end
  end,
})

vim.api.nvim_create_autocmd('VimResized', {
  desc = 'Resize splits on window resize',
  callback = function()
    vim.cmd 'tabdo wincmd ='
  end,
})

vim.api.nvim_create_autocmd('FileType', {
  pattern = 'helm',
  callback = function()
    vim.bo.commentstring = '# %s'
    vim.bo.expandtab = true
    vim.bo.shiftwidth = 2
  end,
})
