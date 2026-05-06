local cmp = require 'blink.cmp'
cmp.build():wait(60000)
cmp.setup {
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
  signature = { enabled = true },
}
