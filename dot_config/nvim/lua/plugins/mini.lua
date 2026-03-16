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

local function filter_show(fs_entry) return true end

local function filter_hide(fs_entry)
  for _, pattern in ipairs(filters_patterns) do
    if string.match(fs_entry.name, pattern) then return false end
  end
  return true
end

return {
  'nvim-mini/mini.nvim',
  dependencies = {
    'nvim-tree/nvim-web-devicons',
  },
  config = function()
    require('mini.ai').setup { n_lines = 500 }
    require('mini.surround').setup()
    require('mini.files').setup { content = { filter = filter_hide } }
  end,
  toggle_hidden_files = function()
    show_filtered_files = not show_filtered_files
    local new_filter = show_filtered_files and filter_show or filter_hide
    require('mini.files').refresh { content = { filter = new_filter } }
  end,
}
