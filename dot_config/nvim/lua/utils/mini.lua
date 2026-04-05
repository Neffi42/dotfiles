local M = {}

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

M.filter_hide = function(fs_entry)
  for _, pattern in ipairs(filters_patterns) do
    if string.match(fs_entry.name, pattern) then return false end
  end
  return true
end

M.toggle_hidden_files = function()
  show_filtered_files = not show_filtered_files
  local new_filter = show_filtered_files and filter_show or filter_hide
  require('mini.files').refresh { content = { filter = new_filter } }
end

return M
