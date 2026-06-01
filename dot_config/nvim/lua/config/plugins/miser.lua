require('miser').setup {
  registry = {
    ['github:llvm/llvm-project'] = { lsp = 'clangd', formatter = { cmd = { 'clang-format' }, filetypes = { 'c', 'cpp', 'objc', 'objcpp', 'cuda' } } },
    ['go:github.com/docker/docker-language-server/cmd/docker-language-server'] = { lsp = 'docker_language_server' },
    ['rust-analyzer'] = { lsp = 'rust_analyzer' },
    ['terraform-ls'] = { lsp = 'terraformls' },
    ['tombi'] = { lsp = 'tombi' },
    ['ty'] = { lsp = 'ty' },
    ['npm:@vtsls/language-server'] = { lsp = 'vtsls' },
    ['npm:yaml-language-server'] = { lsp = 'yamlls' },
  },
}
