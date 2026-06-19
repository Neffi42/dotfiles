require('miser').setup {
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

vim.keymap.set('n', '<leader>ms', '<Cmd>Miser status<CR>', { desc = 'Status' })
vim.keymap.set('n', '<leader>mi', '<Cmd>Miser install<CR>', { desc = 'Install' })
vim.keymap.set('n', '<leader>mf', '<Cmd>Miser format<CR>', { desc = 'Format buffer (Alt)' })
