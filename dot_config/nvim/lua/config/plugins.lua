-- [[ Plugins ]]

vim.pack.add {
  'https://github.com/ellisonleao/gruvbox.nvim',
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/nvim-tree/nvim-web-devicons',
  'https://github.com/windwp/nvim-autopairs',
  'https://github.com/lewis6991/gitsigns.nvim',
  'https://github.com/lukas-reineke/indent-blankline.nvim',
  'https://github.com/NMAC427/guess-indent.nvim',
  'https://github.com/folke/which-key.nvim',
  'https://github.com/folke/todo-comments.nvim',
  'https://github.com/romgrk/barbar.nvim',
  'https://github.com/nvim-lualine/lualine.nvim',
  'https://github.com/j-hui/fidget.nvim',
  'https://github.com/chrisgrieser/nvim-rip-substitute',
  'https://github.com/MagicDuck/grug-far.nvim',
  'https://github.com/carldaws/miser.nvim',
  'https://github.com/neovim/nvim-lspconfig',
  'https://github.com/nvim-mini/mini.nvim',
  'https://github.com/nvim-treesitter/nvim-treesitter',
  'https://github.com/rafamadriz/friendly-snippets',
  { src = 'https://github.com/saghen/blink.cmp', version = vim.version.range '1.0' },
  'https://github.com/kdheepak/lazygit.nvim',
  'https://github.com/nvim-telescope/telescope-fzf-native.nvim',
  'https://github.com/nvim-telescope/telescope-ui-select.nvim',
  'https://github.com/nvim-telescope/telescope.nvim',
  'https://github.com/nvimdev/dashboard-nvim',
  'https://github.com/MeanderingProgrammer/render-markdown.nvim',
  {
    src = 'https://www.github.com/olimorris/codecompanion.nvim',
    version = vim.version.range '^19.0.0',
  },
}

require('gruvbox').setup {
  contrast = '',
}

require('nvim-autopairs').setup {
  check_ts = true,
}

require('gitsigns').setup {
  signs = {
    add = { text = '+' },
    change = { text = '~' },
    delete = { text = '_' },
    topdelete = { text = '‾' },
    changedelete = { text = '~' },
  },
  signs_staged = {
    add = { text = '+' },
    change = { text = '~' },
    delete = { text = '_' },
    topdelete = { text = '‾' },
    changedelete = { text = '~' },
  },
}

require('ibl').setup {
  exclude = {
    filetypes = {
      'dashboard',
      'fzf',
      'checkhealth',
      'help',
    },
  },
}

require('guess-indent').setup()

require('which-key').setup {
  delay = 0,
  icons = { mappings = vim.g.have_nerd_font },
}

require('todo-comments').setup {
  signs = false,
}

require('lualine').setup()

require('fidget').setup {
  notification = {
    override_vim_notify = true,
  },
}

require('rip-substitute').setup()

require('grug-far').setup {
  headerMaxWidth = 80,
}

require('miser').setup()

require('utils.godot').setup()

local mini_utils = require 'utils.mini'
require('mini.files').setup { content = { filter = mini_utils.filter_hide } }
require('mini.ai').setup { n_lines = 500 }
require('mini.surround').setup()
require('mini.trailspace').setup()

local ts_install_dir = vim.fn.stdpath 'data' .. '/site'
vim.opt.rtp:prepend(ts_install_dir)
require('nvim-treesitter').setup {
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
  install_dir = ts_install_dir,
}

require('blink-cmp').setup {
  keymap = {
    preset = 'super-tab',
    ['<C-e>'] = { 'show', 'fallback' },
  },
  appearance = {
    nerd_font_variant = 'mono',
  },
  completion = {
    accept = { auto_brackets = { enabled = true } },
    documentation = { auto_show = true, auto_show_delay_ms = 500 },
    trigger = { show_in_snippet = false },
    ghost_text = { enabled = true },
  },
  sources = {
    default = { 'lsp', 'path', 'snippets', 'buffer' },
  },
  signature = { enabled = true },
  fuzzy = { implementation = 'prefer_rust_with_warning' },
}

local telescope = require 'telescope'
telescope.setup {
  extensions = {
    ['ui-select'] = {
      require('telescope.themes').get_dropdown(),
    },
  },
}
pcall(telescope.load_extension, 'fzf')
pcall(telescope.load_extension, 'ui-select')
pcall(telescope.load_extension, 'fidget')

local dashboard_logo = [[
      ████ ██████           █████      ██
     ███████████             █████ 
     █████████ ███████████████████ ███   ███████████
    █████████  ███    █████████████ █████ ██████████████
   █████████ ██████████ █████████ █████ █████ ████ █████
 ███████████ ███    ███ █████████ █████ █████ ████ █████
██████  █████████████████████ ████ █████ █████ ████ ██████
]]
local pack_utils = require 'utils.pack'
require('dashboard').setup {
  theme = 'hyper',
  config = {
    header = vim.split(dashboard_logo, '\n'),
    shortcut = {
      {
        icon = ' ',
        icon_hl = 'Function',
        desc = 'Files',
        group = 'Label',
        action = 'Telescope find_files',
        key = 'f',
      },
      {
        icon = ' ',
        desc = 'Miser',
        group = 'Number',
        action = 'Miser status',
        key = 'm',
      },
      { desc = '󰊳 Update', group = 'String', action = pack_utils.update, key = 'u' },
      { desc = '󰃢 Clean', group = 'Special', action = pack_utils.clean, key = 'x' },
    },
  },
}

require('codecompanion').setup {
  interactions = {
    cli = {
      agent = 'copilot_cli',
      agents = {
        claude_code = {
          cmd = 'copilot',
          args = {},
          description = 'Copilot CLI',
          provider = 'terminal',
        },
      },
    },
  },
}

require('render-markdown').setup()
