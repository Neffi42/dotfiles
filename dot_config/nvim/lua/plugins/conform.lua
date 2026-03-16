return {
  'stevearc/conform.nvim',
  event = { 'BufWritePre' },
  cmd = { 'ConformInfo' },
  opts = {
    formatters_by_ft = {
      bash = { 'shfmt' },
      css = { 'prettier' },
      gdscript = {
        'gdscript-formatter',
        'gdformat',
        stop_after_first = true,
      },
      go = { 'gofmt' },
      html = { 'prettier' },
      javascript = { 'prettier' },
      lua = { 'stylua' },
      markdown = { 'prettier' },
      python = {
        'ruff_fix',
        'ruff_format',
        'ruff_organize_imports',
      },
      rust = { 'rustfmt' },
      sh = { 'shfmt' },
      typescript = { 'prettier' },
      yaml = { 'prettier' },
      zsh = { 'shfmt' },
    },
    default_format_opts = {
      lsp_format = 'fallback',
    },
    format_on_save = function(bufnr)
      if vim.g.format_on_save then return {
        timeout_ms = 500,
      } end
    end,
    formatters = {
      shfmt = {
        append_args = { '-i', '2' },
      },
    },
  },
  init = function()
    vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
    vim.g.format_on_save = true
  end,
  keys = {
    {
      '<leader>f',
      function() require('conform').format { async = true } end,
      mode = '',
      desc = '[F]ormat buffer',
    },
    {
      '<leader>tf',
      function()
        vim.g.format_on_save = not vim.g.format_on_save
        if vim.g.format_on_save then
          vim.notify('Format-on-save enabled globally', 'info')
        else
          vim.notify('Format-on-save disabled globally', 'info')
        end
      end,
      mode = '',
      desc = '[F]ormat-on-save',
    },
  },
}
