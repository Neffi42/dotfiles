local ts = require 'nvim-treesitter'

ts.setup { install_dir = vim.fn.stdpath 'data' .. '/site' }

-- Async, no-op for already installed parsers
ts.install {
  'bash',
  'c',
  'c_sharp',
  'diff',
  'gdscript',
  'go',
  'gomod',
  'gosum',
  'gowork',
  'html',
  'javascript',
  'jsdoc',
  'json',
  'lua',
  'luadoc',
  'luap',
  'markdown',
  'markdown_inline',
  'printf',
  'python',
  'query',
  'regex',
  'rust',
  'toml',
  'tsx',
  'typescript',
  'vim',
  'vimdoc',
  'xml',
  'yaml',
}

-- nvim-treesitter `main` doesn't enable features itself: start highlight, folds and indent per buffer
vim.api.nvim_create_autocmd('FileType', {
  desc = 'Enable treesitter highlight, folds and indent',
  callback = function(args)
    if not pcall(vim.treesitter.start, args.buf) then
      return
    end
    vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
    vim.wo[0][0].foldmethod = 'expr'
    vim.wo[0][0].foldlevel = 99
    vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end,
})
