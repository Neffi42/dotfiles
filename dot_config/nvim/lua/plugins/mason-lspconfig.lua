return {
  'mason-org/mason-lspconfig.nvim',
  opts = {},
  dependencies = {
    {
      'mason-org/mason.nvim',
      opts = {
        ui = {
          icons = {
            package_installed = '✓',
            package_pending = '➜',
            package_uninstalled = '✗',
          },
        },
      },
    },
    {
      'neovim/nvim-lspconfig',
      config = function()
        --[[
        Don't forget Godot -> Settings -> General -> Text Editor -> External:
          - Exec Path: path/to/nvim
          - Exec Flags: --server /tmp/godot.pipe --remote-send "<esc>:n {file}<CR>:call cursor({line},{col})<CR>"
          - Use External Editor: on
        --]]
        --
        vim.lsp.enable 'gdscript'
      end,
    },
  },
}
