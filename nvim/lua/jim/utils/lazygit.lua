local M = {}

-- Open lazygit in a floating window for the current file's repo
function M.open()
  local o = vim.o
  if vim.fn.executable("lazygit") == 0 then
    return vim.notify("lazygit is not installed", vim.log.levels.ERROR)
  end
  local cwd = vim.fs.root(0, ".git") or vim.fn.getcwd()
  local width, height = math.floor(o.columns * 0.9), math.floor(o.lines * 0.9)
  local buf = vim.api.nvim_create_buf(false, true)
  vim.bo[buf].bufhidden = "wipe"
  local win = vim.api.nvim_open_win(buf, true, {
    relative = "editor",
    width = width,
    height = height,
    col = math.floor((o.columns - width) / 2),
    row = math.floor((o.lines - height) / 2) - 1,
    style = "minimal",
    border = "rounded",
  })
  vim.fn.jobstart({ "lazygit" }, {
    term = true,
    cwd = cwd,
    on_exit = function()
      if vim.api.nvim_win_is_valid(win) then
        vim.api.nvim_win_close(win, true)
      end
      vim.cmd.checktime()
    end,
  })
  vim.cmd.startinsert()
end

return M
