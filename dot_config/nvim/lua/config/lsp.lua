-- VSCode-like LSP UX: mouse hover, mouse back/forward, semantic occurrence highlight.
-- Ctrl+click / <C-]> already jump to definition through LSP's 'tagfunc'.

-- Mouse hover ----------------------------------------------------------

vim.o.mousemoveevent = true

local hover_delay = 500
local timer = assert(vim.uv.new_timer())
local hover = { win = nil, key = nil, pending = nil }

local function close_hover()
  if hover.win and vim.api.nvim_win_is_valid(hover.win) then vim.api.nvim_win_close(hover.win, true)
  end
  hover.win, hover.key = nil, nil
end

-- Identifier under the mouse, keyed by its start so moving within it doesn't re-trigger.
local function symbol_at_mouse()
  local pos = vim.fn.getmousepos()
  if pos.winid == 0 or pos.line == 0 then
    return
  end
  local buf = vim.api.nvim_win_get_buf(pos.winid)
  local text = vim.api.nvim_buf_get_lines(buf, pos.line - 1, pos.line, false)[1] or ''
  local col = pos.column
  if not text:sub(col, col):match '[%w_]' then
    return
  end
  local start = col
  while start > 1 and text:sub(start - 1, start - 1):match '[%w_]' do
    start = start - 1
  end
  return {
    buf = buf,
    line = pos.line - 1,
    col = col - 1,
    text = text,
    key = ('%d:%d:%d'):format(pos.winid, pos.line, start),
  }
end

local function show_hover(sym)
  if #vim.lsp.get_clients { bufnr = sym.buf, method = 'textDocument/hover' } == 0 then
    return
  end
  vim.lsp.buf_request_all(sym.buf, 'textDocument/hover', function(client)
    return {
      textDocument = vim.lsp.util.make_text_document_params(sym.buf),
      position = {
        line = sym.line,
        character = vim.str_utfindex(sym.text, client.offset_encoding, sym.col, false),
      },
    }
  end, function(results)
    -- Mouse moved on while the server was answering
    if hover.pending ~= sym.key then
      return
    end
    local lines = {}
    for _, res in pairs(results) do
      if res.result and res.result.contents then
        if #lines > 0 then
          table.insert(lines, '---')
        end
        vim.list_extend(lines, vim.lsp.util.convert_input_to_markdown_lines(res.result.contents))
      end
    end
    lines = vim.split(table.concat(lines, '\n'), '\n', { trimempty = true })
    if #lines == 0 then
      return
    end
    close_hover()
    local _, win = vim.lsp.util.open_floating_preview(lines, 'markdown', {
      relative = 'mouse',
      max_width = 100,
      max_height = 25,
      close_events = { 'CursorMoved', 'InsertEnter', 'BufLeave', 'WinScrolled' },
    })
    hover.win, hover.key = win, sym.key
    -- Float closed by close_events: forget it so the same symbol can re-trigger
    vim.api.nvim_create_autocmd('WinClosed', {
      pattern = tostring(win),
      once = true,
      callback = function()
        if hover.win == win then
          hover.win, hover.key = nil, nil
        end
      end,
    })
  end)
end

vim.keymap.set('n', '<MouseMove>', function()
  -- Let the mouse enter the float (to scroll or select in it)
  if hover.win and vim.fn.getmousepos().winid == hover.win then
    return
  end
  local sym = symbol_at_mouse()
  if sym and sym.key == hover.key then
    return
  end
  timer:stop()
  close_hover()
  hover.pending = sym and sym.key
  if sym then
    timer:start(
      hover_delay,
      0,
      vim.schedule_wrap(function()
        show_hover(sym)
      end)
    )
  end
end, { desc = 'LSP hover under mouse' })

-- Keymaps --------------------------------------------------------------

vim.keymap.set('n', 'grh', vim.lsp.buf.hover, { desc = 'LSP Hover' })

-- Mouse back/forward buttons walk the jumplist, like VSCode's navigate back/forward
vim.keymap.set('n', '<X1Mouse>', '<C-o>', { desc = 'Jump back' })
vim.keymap.set('n', '<X2Mouse>', '<C-i>', { desc = 'Jump forward' })

-- Workspace edits ------------------------------------------------------

-- Save files touched by a multi-file workspace edit (rename, code actions, server
-- workspace/applyEdit) instead of leaving them modified in background buffers.
-- Single-file edits stay unsaved, like any other edit.
local apply_workspace_edit = vim.lsp.util.apply_workspace_edit
---@diagnostic disable-next-line: duplicate-set-field
vim.lsp.util.apply_workspace_edit = function(workspace_edit, position_encoding)
  apply_workspace_edit(workspace_edit, position_encoding)
  local uris = {}
  for _, change in ipairs(workspace_edit.documentChanges or {}) do
    if change.textDocument then
      uris[change.textDocument.uri] = true
    end
  end
  for uri in pairs(workspace_edit.changes or {}) do
    uris[uri] = true
  end
  if vim.tbl_count(uris) < 2 then
    return
  end
  for uri in pairs(uris) do
    local buf = vim.fn.bufnr(vim.uri_to_fname(uri))
    if buf ~= -1 and vim.bo[buf].modified then
      vim.api.nvim_buf_call(buf, function()
        vim.cmd 'silent! update'
      end)
    end
  end
end

-- Occurrence highlight -------------------------------------------------

vim.api.nvim_create_autocmd('LspAttach', {
  desc = 'Highlight LSP references of the symbol under cursor',
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if not client or not client:supports_method('textDocument/documentHighlight', args.buf) then
      return
    end
    -- Semantic highlight replaces mini.cursorword's textual one in this buffer
    vim.b[args.buf].minicursorword_disable = true

    local group = vim.api.nvim_create_augroup('lsp-highlight-' .. args.buf, { clear = true })
    vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
      group = group,
      buffer = args.buf,
      callback = vim.lsp.buf.document_highlight,
    })
    vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI', 'BufLeave' }, {
      group = group,
      buffer = args.buf,
      callback = vim.lsp.buf.clear_references,
    })
    vim.api.nvim_create_autocmd('LspDetach', {
      group = group,
      buffer = args.buf,
      callback = function(ev)
        if ev.data.client_id ~= client.id then
          return
        end
        vim.lsp.util.buf_clear_references(args.buf)
        vim.api.nvim_del_augroup_by_id(group)
        vim.b[args.buf].minicursorword_disable = nil
      end,
    })
  end,
})
