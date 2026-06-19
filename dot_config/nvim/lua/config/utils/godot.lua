local M = {}
local pipe_file = '/tmp/godot.pipe'
local paths_to_check = { '/', '/../' }
local is_godot_project = false

--[[
Don't forget Godot -> Settings -> General -> Text Editor -> External:
- Exec Path: path/to/nvim
- Exec Flags: --server /tmp/godot.pipe --remote-send "<esc>:n {file}<CR>:call cursor({line},{col})<CR>"
- Use External Editor: on
--]]
-- iterate over paths and check

M.setup = function()
  for _, value in pairs(paths_to_check) do
    if vim.uv.fs_stat(vim.fn.getcwd() .. value .. 'project.godot') then
      is_godot_project = true
      break
    end
  end

  local is_server_running = vim.uv.fs_stat(pipe_file)
  if is_godot_project and not is_server_running then
    vim.fn.serverstart(pipe_file)
  end

  if is_godot_project then
    vim.lsp.enable 'gdscript'
  end
end

return M
