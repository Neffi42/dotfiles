local conform = require 'conform'

local oxfmt_filetypes = {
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
}

local formatters_by_ft = {
  c = { 'clang_format' },
  cpp = { 'clang_format' },
  objc = { 'clang_format' },
  objcpp = { 'clang_format' },
  cuda = { 'clang_format' },
  go = { 'gofumpt' },
  lua = { 'stylua' },
  python = { 'ruff_format' },
  rust = { 'rustfmt' },
  sh = { 'shfmt' },
  bash = { 'shfmt' },
  zsh = { 'shfmt' },
}
for _, ft in ipairs(oxfmt_filetypes) do
  formatters_by_ft[ft] = { 'oxfmt' }
end

vim.g.autoformat = false

conform.setup {
  formatters_by_ft = formatters_by_ft,
  default_format_opts = { lsp_format = 'fallback' },
  format_on_save = function()
    if vim.g.autoformat then
      return { timeout_ms = 1000 }
    end
  end,
}

vim.keymap.set({ 'n', 'x' }, '<leader>bf', function()
  conform.format { async = true }
end, { desc = 'Format buffer' })
vim.keymap.set('n', '<leader>tf', function()
  vim.g.autoformat = not vim.g.autoformat
  vim.notify('autoformat ' .. (vim.g.autoformat and 'on' or 'off'))
end, { desc = 'Auto format' })
