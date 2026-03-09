local logo = [[
      ████ ██████           █████      ██                    
     ███████████             █████                            
     █████████ ███████████████████ ███   ███████████  
    █████████  ███    █████████████ █████ ██████████████  
   █████████ ██████████ █████████ █████ █████ ████ █████  
 ███████████ ███    ███ █████████ █████ █████ ████ █████ 
██████  █████████████████████ ████ █████ █████ ████ ██████
]]

return {
  'nvimdev/dashboard-nvim',
  event = 'VimEnter',
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  opts = {
    theme = 'hyper',
    config = {
      header = vim.split(logo, '\n'),
      shortcut = {
        {
          icon = ' ',
          icon_hl = 'Function',
          desc = 'Files',
          group = 'Label',
          action = 'Telescope find_files',
          key = 'f',
        },
        { desc = '󰊳 Update', group = 'String', action = 'Lazy update', key = 'u' },
        {
          icon = ' ',
          desc = 'Mason',
          group = 'Number',
          action = 'Mason',
          key = 'm',
        },
      },
    },
  },
}
