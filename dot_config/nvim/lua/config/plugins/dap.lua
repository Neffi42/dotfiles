local dap = require 'dap'
local dap_go = require 'dap-go'

require('dap-view').setup { auto_toggle = true }
dap_go.setup()

vim.fn.sign_define('DapBreakpoint', { text = '●', texthl = 'DiagnosticError' })
vim.fn.sign_define('DapBreakpointCondition', { text = '◆', texthl = 'DiagnosticWarn' })
vim.fn.sign_define('DapStopped', { text = '▶', texthl = 'DiagnosticOk', linehl = 'Visual' })

local function map(l, r, desc)
  vim.keymap.set('n', l, r, { desc = desc })
end

map('<leader>db', dap.toggle_breakpoint, 'Toggle breakpoint')
map('<leader>dB', function()
  dap.set_breakpoint(vim.fn.input 'Condition: ')
end, 'Conditional breakpoint')
map('<leader>dc', dap.continue, 'Continue / start')
map('<leader>dn', dap.step_over, 'Step over')
map('<leader>di', dap.step_into, 'Step into')
map('<leader>do', dap.step_out, 'Step out')
map('<leader>dC', dap.run_to_cursor, 'Run to cursor')
map('<leader>dl', dap.run_last, 'Run last')
map('<leader>dt', dap.terminate, 'Terminate')
map('<leader>du', '<Cmd>DapViewToggle<CR>', 'Toggle UI')
map('<leader>dw', '<Cmd>DapViewWatch<CR>', 'Watch word under cursor')
map('<leader>de', function()
  require('dap.ui.widgets').hover()
end, 'Eval under cursor')
map('<leader>dT', dap_go.debug_test, 'Debug nearest test')
