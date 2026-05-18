local M = {}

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

M.filter = filter_show

M.toggle_hidden_files = function()
  M.filter = M.filter == filter_hide and filter_show or filter_hide
  require('mini.files').refresh { content = { filter = M.filter } }
end

return M
