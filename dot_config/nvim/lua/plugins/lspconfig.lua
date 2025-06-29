return {
  "neovim/nvim-lspconfig",
  opts = {
    format_notify = true,
    servers = {
      bashls = {
        filetypes = { "sh", "zsh" },
      },
    },
  },
}
