-- Highlight, edit, and navigate code
return {
  'nvim-treesitter/nvim-treesitter',
  lazy = false,
  build = ':TSUpdate',
  opts = {
    indent = { enable = true },
    highlight = { enable = true },
    folds = { enable = true },
    ensure_installed = {
      'bash',
      'c',
      'c_sharp',
      'diff',
      'gdscript',
      'go',
      'html',
      'javascript',
      'jsdoc',
      'json',
      'jsonc',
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
    },
  },
  config = function(_, opts)
    opts.install_dir = vim.fn.stdpath("data") .. "/site"
    vim.opt.rtp:prepend(opts.install_dir)
    require("nvim-treesitter").setup(opts)
  end,
}
