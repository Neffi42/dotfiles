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
  'https://github.com/neovim/nvim-lspconfig',
  'https://github.com/nvim-mini/mini.nvim',
  'https://github.com/nvim-treesitter/nvim-treesitter',
  'https://github.com/rafamadriz/friendly-snippets',
  'https://github.com/saghen/blink.lib',
  'https://github.com/saghen/blink.cmp',
  'https://github.com/kdheepak/lazygit.nvim',
  'https://github.com/nvim-telescope/telescope-fzf-native.nvim',
  'https://github.com/nvim-telescope/telescope-ui-select.nvim',
  'https://github.com/nvim-telescope/telescope.nvim',
  'https://github.com/MeanderingProgrammer/render-markdown.nvim',
  {
    src = 'https://www.github.com/olimorris/codecompanion.nvim',
    version = vim.version.range '^19.0.0',
  },
  {

    src = 'https://github.com/carldaws/miser.nvim',
    version = 'main',
  },
}

for _, file_path in ipairs(vim.api.nvim_get_runtime_file('lua/config/plugins/*.lua', true)) do
  local file_name = file_path:match '([^/]+)%.lua$'
  if file_name ~= 'init' then
    local module_path = 'config.plugins.' .. file_name
    local status_ok, err = pcall(require, module_path)
    if not status_ok then vim.api.nvim_err_writeln('Failed to load ' .. module_path .. '\n' .. err) end
  end
end
