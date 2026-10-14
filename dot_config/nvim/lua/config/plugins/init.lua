vim.pack.add {
  'https://github.com/nvim-mini/mini.nvim',
  'https://github.com/rebelot/kanagawa.nvim',
  'https://github.com/f-person/auto-dark-mode.nvim',
  'https://github.com/NMAC427/guess-indent.nvim',
  'https://github.com/nvim-lua/plenary.nvim', -- Depedency to grug-far.nvim
  'https://github.com/MagicDuck/grug-far.nvim',
  'https://github.com/FylerOrg/fyler.nvim',
  'https://github.com/chrisgrieser/nvim-rip-substitute',
  'https://github.com/neovim/nvim-lspconfig',
  'https://github.com/nvim-treesitter/nvim-treesitter',
  'https://github.com/rafamadriz/friendly-snippets',
  'https://github.com/budimanjojo/k8s-snippets',
  'https://github.com/kdheepak/lazygit.nvim',
  'https://github.com/lewis6991/gitsigns.nvim',
  'https://github.com/sindrets/diffview.nvim',
  'https://github.com/MeanderingProgrammer/render-markdown.nvim',
  'https://github.com/carldaws/miser.nvim',
  'https://github.com/ibhagwan/fzf-lua',
  'https://github.com/m4xshen/hardtime.nvim',
  'https://github.com/mfussenegger/nvim-dap',
  { src = 'https://github.com/igorlfs/nvim-dap-view', version = vim.version.range '1.*' },
  'https://github.com/leoluz/nvim-dap-go',
  'https://github.com/nvim-neotest/nvim-nio', -- Depedency to neotest
  'https://github.com/nvim-neotest/neotest',
  'https://github.com/fredrikaverpil/neotest-golang',
}

for _, file_path in ipairs(vim.api.nvim_get_runtime_file('lua/config/plugins/*.lua', true)) do
  local file_name = file_path:match '([^/]+)%.lua$'
  if file_name ~= 'init' then
    local module_path = 'config.plugins.' .. file_name
    local status_ok, err = pcall(require, module_path)
    if not status_ok then
      vim.notify('Failed to load ' .. module_path .. '\n' .. err, vim.log.ERROR)
    end
  end
end
