return {
  {
    "echasnovski/mini.trailspace",
    version = false,
    config = function()
      require("mini.trailspace").setup()
        vim.api.nvim_create_autocmd("BufWritePre", {
        callback = function()
          local trailspace = require("mini.trailspace")
          trailspace.trim()
          trailspace.trim_last_lines()
        end,
      })
    end,
  },
}
