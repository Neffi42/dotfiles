vim.lsp.config('gopls', {
  cmd_env = { GOMEMLIMIT = '3GiB' },
  settings = {
    gopls = {
      buildFlags = {
        '-tags=gatewayAPIConformance,gatewayAPIConformanceMerged,knativeConformance',
      },
      directoryFilters = { '-**/node_modules', '-webui' },
    },
  },
})

vim.lsp.config('lua_ls', {
  -- Neovim runtime and LuaJIT, unless the project has its own .luarc
  on_init = function(client)
    if client.workspace_folders then
      local root = client.workspace_folders[1].name
      if vim.uv.fs_stat(root .. '/.luarc.json') or vim.uv.fs_stat(root .. '/.luarc.jsonc') then
        return
      end
    end
    client.config.settings.Lua = vim.tbl_deep_extend('force', client.config.settings.Lua or {}, {
      runtime = { version = 'LuaJIT', path = { 'lua/?.lua', 'lua/?/init.lua' } },
      workspace = {
        checkThirdParty = false,
        library = { vim.env.VIMRUNTIME, '${3rd}/luv/library' },
      },
    })
  end,
  settings = { Lua = {} },
})

-- Enable only the servers installed on this machine. Binaries are explicit: some lspconfig
-- configs define cmd as a function.
local servers = {
  clangd = 'clangd',
  gopls = 'gopls',
  helm_ls = 'helm_ls',
  lua_ls = 'lua-language-server',
  ruff = 'ruff',
  rust_analyzer = 'rust-analyzer',
  tofu_ls = 'tofu-ls',
  tombi = 'tombi',
  ty = 'ty',
  vtsls = 'vtsls',
  yamlls = 'yaml-language-server',
}
for name, bin in pairs(servers) do
  if vim.fn.executable(bin) == 1 then
    vim.lsp.enable(name)
  end
end
