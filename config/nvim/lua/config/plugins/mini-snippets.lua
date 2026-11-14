local snippets = require('mini.snippets')

local yaml_patterns = {
  'yaml/**/*.json',
  '**/yaml.json',
  'kubernetes.json',
  'docker/docker-compose.json',
  '*-api.json', -- k8s-snippets: k8s_io, cert-manager_io, toolkit_fluxcd_io, etc.
}

snippets.setup({
  snippets = {
    snippets.gen_loader.from_lang({
      lang_patterns = { yaml = yaml_patterns, helm = yaml_patterns },
    }),
  },
})

snippets.start_lsp_server()

local make_stop = function()
  local au_opts = { pattern = '*:n', once = true }
  au_opts.callback = function()
    while MiniSnippets.session.get() do
      MiniSnippets.session.stop()
    end
  end
  vim.api.nvim_create_autocmd('ModeChanged', au_opts)
end

local opts = { pattern = 'MiniSnippetsSessionStart', callback = make_stop }
vim.api.nvim_create_autocmd('User', opts)
