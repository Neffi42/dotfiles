require('miser').setup {
  registry = {
    ['terraform-ls'] = { lsp = 'terraformls' },
    ['tombi'] = { lsp = 'tombi' },
    ['npm:yaml-language-server'] = { lsp = 'yamlls' },
  },
}
