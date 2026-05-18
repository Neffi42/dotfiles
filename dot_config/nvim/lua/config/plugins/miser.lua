require('miser').setup {
  registry = {
    ['go:github.com/docker/docker-language-server/cmd/docker-language-server'] = { lsp = 'docker_language_server' },
    ['rust-analyzer'] = { lsp = 'rust_analyzer' },
    ['terraform-ls'] = { lsp = 'terraformls' },
    ['tombi'] = { lsp = 'tombi' },
    ['npm:yaml-language-server'] = { lsp = 'yamlls' },
  },
}
