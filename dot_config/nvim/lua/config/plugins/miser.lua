require('miser').setup {
  registry = {
    ['rust-analyzer'] = { lsp = 'rust_analyzer' },
    ['terraform-ls'] = { lsp = 'terraformls' },
    ['tombi'] = { lsp = 'tombi' },
    ['npm:yaml-language-server'] = { lsp = 'yamlls' },
  },
}
