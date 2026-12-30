local au = vim.api.nvim_create_autocmd
-- Briefly highlight copied text
au("TextYankPost", {
  callback = function()
    vim.hl.hl_op()
  end,
})

-- Reload files changed by other programs
au({ "FocusGained", "TermClose" }, {
  callback = function()
    if vim.bo.buftype ~= "nofile" then
      vim.cmd.checktime()
    end
  end,
})

-- Keep splits equal when the terminal or tmux pane changes size, such as with tmux zoom
au("VimResized", {
  callback = function()
    for _, tab in ipairs(vim.api.nvim_list_tabpages()) do
      vim.api.nvim_win_call(vim.api.nvim_tabpage_get_win(tab), function()
        vim.cmd.wincmd("=")
      end)
    end
  end,
})

-- Reopen files at the last cursor position
au("BufReadPost", {
  callback = function(ev)
    if vim.bo[ev.buf].filetype == "gitcommit" then
      return
    end
    local mark = vim.api.nvim_buf_get_mark(ev.buf, '"')
    if mark[1] > 0 and mark[1] <= vim.api.nvim_buf_line_count(ev.buf) then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- Create missing folders on save
au("BufWritePre", {
  callback = function(ev)
    if ev.match:match("^%w%w+:[\\/][\\/]") then
      return
    end
    vim.fn.mkdir(vim.fn.fnamemodify(ev.match, ":p:h"), "p")
  end,
})

-- Hybrid line numbers: relative normally, absolute while typing
au("ModeChanged", {
  pattern = { "*:[iR]*", "[iR]*:*" },
  callback = function()
    if vim.wo.number then
      local typing = vim.v.event.new_mode:match("^[iR]") ~= nil
      vim.opt_local.relativenumber = not typing
    end
  end,
})

-- Treat foo-bar as one word where names use dashes.
-- Not in code, where the dash is a minus sign: ADDR_W-1 must stay two words
au("FileType", {
  pattern = { "css", "scss", "less", "html", "yaml", "markdown", "text" },
  callback = function()
    vim.opt_local.iskeyword:append("-")
  end,
})

-- Highlight the cursor line only in the active window.
-- Only file windows change, so the sidebar keeps marking the open file, and pop-ups change nothing.
local file_types = { [""] = true, help = true, acwrite = true, nowrite = true } -- 'buftype' values
local function is_floating(win)
  return vim.api.nvim_win_get_config(win).relative ~= ""
end
au({ "WinEnter", "BufWinEnter" }, {
  callback = vim.schedule_wrap(function()
    local active = vim.api.nvim_get_current_win()
    if is_floating(active) then
      return
    end
    for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
      local buf = vim.api.nvim_win_get_buf(win)
      if file_types[vim.bo[buf].buftype] and not is_floating(win) then
        vim.api.nvim_set_option_value("cursorline", win == active, { win = win, scope = "local" })
      end
    end
  end),
})
