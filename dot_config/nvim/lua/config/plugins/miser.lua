require('miser').setup {
  auto_format = false,
  registry = {
    ['github:clangd/clangd'] = {
      lsp = 'clangd',
    },
    ['pipx:clang-format'] = {
      formatter = {
        cmd = { 'clang-format', '-i' },
        filetypes = { 'c', 'cpp', 'objc', 'objcpp', 'cuda' },
      },
    },
    ['gofumpt'] = { formatter = { cmd = { 'gofumpt', '-w' }, filetypes = { 'go' } } },
    ['go:golang.org/x/tools/gopls'] = {
      lsp = 'gopls',
      config = {
        cmd_env = { GOMEMLIMIT = '3GiB' },
        settings = {
          gopls = {
            buildFlags = {
              '-tags=gatewayAPIConformance,gatewayAPIConformanceMerged,knativeConformance',
            },
            directoryFilters = { '-**/node_modules', '-webui' },
          },
        },
      },
    },
    ['helm-ls'] = { lsp = 'helm_ls' },
    ['oxfmt'] = {
      formatter = {
        cmd = { 'oxfmt' },
        filetypes = {
          'javascript',
          'javascriptreact',
          'typescript',
          'typescriptreact',
          'toml',
          'json',
          'jsonc',
          'json5',
          'yaml',
          'html',
          'vue',
          'handlebars',
          'css',
          'scss',
          'less',
          'graphql',
          'markdown',
        },
      },
    },
    ['rust'] = { formatter = { cmd = { 'rustfmt' }, filetypes = { 'rust' } } },
    ['github:opentofu/tofu-ls'] = { lsp = 'tofu_ls' },
    ['tombi'] = { lsp = 'tombi' },
    ['ty'] = { lsp = 'ty' },
    ['npm:@vtsls/language-server'] = { lsp = 'vtsls' },
    ['npm:yaml-language-server'] = { lsp = 'yamlls' },
  },
}

vim.keymap.set('n', '<leader>bf', function()
  -- Miser formats the file on disk: write pending changes first
  vim.cmd 'silent! update'
  vim.cmd 'Miser format'
end, { desc = 'Format buffer' })
vim.keymap.set('n', '<leader>tf', function()
  local miser = require('miser')
  miser.opts.auto_format = not miser.opts.auto_format
  require('miser.format').refresh(miser.state, miser.opts)
  require('miser.lsp').setup_format_on_save(miser.state, miser.opts)
  vim.notify('miser: auto_format ' .. (miser.opts.auto_format and 'on' or 'off'))
end, { desc = 'Auto format' })
