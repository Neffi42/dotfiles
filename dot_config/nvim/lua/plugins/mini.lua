-- Collection of various small independent plugins/modules
local show_filtered_files = false
local filters_patterns = {
  '^%.',
  '%.uid$',
  '%.import$',
  '^%.godot$',
  '^%.mono$',
  '^godot.*%.tmp$',
}

local filter_show = function(fs_entry) return true end

local filter_hide = function(fs_entry)
  for _, pattern in ipairs(filters_patterns) do
    if string.match(fs_entry.name, pattern) then return false end
  end
  return true
end

local toggle_hidden_files = function()
  show_filtered_files = not show_filtered_files
  local new_filter = show_filtered_files and filter_show or filter_hide
  require('mini.files').refresh { content = { filter = new_filter } }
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

return {
  {
    'nvim-mini/mini.nvim',
    dependencies = {
      'nvim-tree/nvim-web-devicons',
    },
    config = function()
      require('mini.ai').setup { n_lines = 500 }
      require('mini.surround').setup()
      require('mini.files').setup { content = { filter = filter_hide } }
    end,
    keys = {
      { '<leader>e', ':lua if not MiniFiles.close() then MiniFiles.open(vim.api.nvim_buf_get_name(0)) end<CR>', desc = '[E]xplore', silent = true },
      { '<leader>E', ':lua if not MiniFiles.close() then MiniFiles.open(nil, false) end<CR>', desc = '[E]xplore CWD', silent = true },
    },
  },
}
