require('render-markdown').setup()

vim.keymap.set('n', '<leader>tm', function()
  local ok, render_md = pcall(require, 'render-markdown')

  if ok then
    render_md.toggle()
    vim.notify('Render Markdown toggled', vim.log.levels.INFO, { title = 'render-markdown' })
  else
    vim.notify('render-markdown.nvim is not installed or loaded.', vim.log.levels.WARN)
  end
end, { desc = 'Render Markdown' })
