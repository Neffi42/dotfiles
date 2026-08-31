require('miser').setup {
  auto_format = true,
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
    ['go:github.com/docker/docker-language-server/cmd/docker-language-server'] = {
      lsp = 'docker_language_server',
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
    ['rust-analyzer'] = { lsp = 'rust_analyzer' },
    ['terraform-ls'] = { lsp = 'terraformls' },
    ['tombi'] = { lsp = 'tombi' },
    ['ty'] = { lsp = 'ty' },
    ['npm:@vtsls/language-server'] = { lsp = 'vtsls' },
    ['npm:yaml-language-server'] = { lsp = 'yamlls' },
  },
}

vim.keymap.set('n', '<leader>bf', '<Cmd>Miser format<CR>', { desc = 'Format buffer' })
vim.keymap.set('n', '<leader>tf', function()
  local miser = require('miser')
  miser.opts.auto_format = not miser.opts.auto_format
  require('miser.format').refresh(miser.state, miser.opts)
  require('miser.lsp').setup_format_on_save(miser.state, miser.opts)
  vim.notify('miser: auto_format ' .. (miser.opts.auto_format and 'on' or 'off'))
end, { desc = 'Auto format' })
