local neotest = require 'neotest'

neotest.setup {
  adapters = {
    require 'neotest-golang' {
      runner = 'gotestsum',
      go_test_args = { '-v', '-race', '-count=1' },
      dap_mode = 'dap-go',
      testify_enabled = false,
    },
  },
  output = { open_on_run = false },
  quickfix = { open = false },
}

local function map(l, r, desc)
  vim.keymap.set('n', l, r, { desc = desc })
end

map('<leader>Tn', neotest.run.run, 'Run nearest')
map('<leader>Tf', function()
  neotest.run.run(vim.fn.expand '%')
end, 'Run file')
map('<leader>Tp', function()
  neotest.run.run(vim.fn.expand '%:p:h')
end, 'Run package')
map('<leader>Ta', function()
  neotest.run.run(vim.uv.cwd())
end, 'Run all')
map('<leader>Td', function()
  neotest.run.run { strategy = 'dap' }
end, 'Debug nearest')
map('<leader>Tl', neotest.run.run_last, 'Run last')
map('<leader>Tx', neotest.run.stop, 'Stop')
map('<leader>Ts', neotest.summary.toggle, 'Summary tree')
map('<leader>To', function()
  neotest.output.open { enter = true }
end, 'Output (nearest)')
map('<leader>TO', neotest.output_panel.toggle, 'Output panel')
map('<leader>Tw', function()
  neotest.watch.toggle(vim.fn.expand '%')
end, 'Watch file')
map(']t', function()
  neotest.jump.next { status = 'failed' }
end, 'Next failed test')
map('[t', function()
  neotest.jump.prev { status = 'failed' }
end, 'Prev failed test')
