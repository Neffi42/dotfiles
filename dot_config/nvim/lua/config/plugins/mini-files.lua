local filters_patterns = {
  '^%.',
  '%.uid$',
  '%.import$',
  '^%.godot$',
  '^%.mono$',
  '^godot.*%.tmp$',
}

local function filter_show(fs_entry)
  return true
end

local function filter_hide(fs_entry)
  for _, pattern in ipairs(filters_patterns) do
    if string.match(fs_entry.name, pattern) then
      return false
    end
  end
  return true
end

local current_filter = filter_show

require('mini.files').setup({
  content = { filter = current_filter },
})

vim.keymap.set(
  'n',
  '<leader>e',
  ':lua if not MiniFiles.close() then MiniFiles.open(vim.api.nvim_buf_get_name(0)) end<CR>',
  { desc = 'Explore', silent = true }
)
vim.keymap.set(
  'n',
  '<leader>E',
  ':lua if not MiniFiles.close() then MiniFiles.open(nil, false) end<CR>',
  { desc = 'Explore CWD', silent = true }
)

local function toggle_hidden_files()
  current_filter = (current_filter == filter_hide) and filter_show or filter_hide
  require('mini.files').refresh({ content = { filter = current_filter } })
end

vim.api.nvim_create_autocmd('User', {
  pattern = 'MiniFilesBufferCreate',
  callback = function(args)
    local buf_id = args.data.buf_id
    vim.keymap.set('n', '<leader>te', toggle_hidden_files, {
      buffer = buf_id,
      desc = '[E]xplorer Hidden Files',
    })
  end,
})
