local M = {}

M.update = function()
  vim.api.nvim_create_autocmd('BufWritePost', {
    pattern = '*nvim-pack-lock.json',
    once = true,
    callback = function()
      vim.notify('Updates confirmed. Restarting Neovim...', vim.log.levels.INFO)
      vim.defer_fn(function() restart() end, 100)
    end,
    desc = 'Wait for vim.pack review confirmation, then restart',
  })
  vim.pack.update()
end

vim.api.nvim_create_user_command('PackUpdate', M.update, {
  desc = 'Update vim.pack plugins',
})

M.clean = function()
  local inactive_plugins = vim.iter(vim.pack.get()):filter(function(x) return not x.active end):map(function(x) return x.spec.name end):totable()

  if #inactive_plugins == 0 then
    vim.notify('Everything is clean! No inactive plugins found.', vim.log.levels.INFO)
    return
  end

  vim.pack.del(inactive_plugins)

  local msg = 'Successfully removed ' .. #inactive_plugins .. ' plugin(s):\n- ' .. table.concat(inactive_plugins, '\n- ')
  vim.notify(msg, vim.log.levels.INFO)
end

vim.api.nvim_create_user_command('PackClean', M.clean, {
  desc = 'Remove inactive vim.pack plugins from disk',
})

M.restore = function()
  vim.api.nvim_create_autocmd('BufWritePost', {
    pattern = '*nvim-pack-lock.json',
    once = true,
    callback = function()
      M.clean()
      vim.defer_fn(function()
        vim.notify('Restore & Clean complete. Restarting Neovim...', vim.log.levels.INFO)
        restart()
      end, 500)
    end,
    desc = 'Wait for vim.pack review confirmation, then restart',
  })

  vim.notify('Restoring plugins from lockfile...', vim.log.levels.INFO)
  vim.pack.update(nil, { target = 'lockfile' })
end

vim.api.nvim_create_user_command('PackRestore', M.restore, {
  desc = 'Restore vim.pack plugins from lockfile',
})

return M
