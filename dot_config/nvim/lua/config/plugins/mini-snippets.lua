local snippets = require('mini.snippets')
snippets.setup({
  snippets = {
    snippets.gen_loader.from_lang({
      lang_patterns = {
        yaml = {
          'yaml/**/*.json',
          '**/yaml.json',
          'kubernetes.json',
          'docker/docker-compose.json',
        },
      },
    }),
  },
})

snippets.start_lsp_server({ match = false })
