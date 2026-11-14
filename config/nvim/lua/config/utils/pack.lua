local M = {}

local function clean()
  local inactive_plugins = vim
    .iter(vim.pack.get())
    :filter(function(x)
      return not x.active
    end)
    :map(function(x)
      return x.spec.name
    end)
    :totable()

  if #inactive_plugins == 0 then
    vim.notify('Everything is clean! No inactive plugins found.', vim.log.levels.INFO)
    return
  end

  vim.pack.del(inactive_plugins)

  local msg = 'Successfully removed '
    .. #inactive_plugins
    .. ' plugin(s):\n- '
    .. table.concat(inactive_plugins, '\n- ')
  vim.notify(msg, vim.log.levels.INFO)
end

M.setup = function()
  vim.keymap.set('n', '<leader>pu', vim.pack.update, { desc = 'Update' })

  vim.keymap.set('n', '<leader>pc', clean, { desc = 'Clean' })
  vim.api.nvim_create_user_command('PackClean', clean, {
    desc = 'Remove inactive vim.pack plugins from disk',
  })
end

return M
