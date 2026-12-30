local M = {}

-- The file to show in place of a closed one: the last one used, else any other open file
local function next_buffer(closing)
  local last = vim.fn.bufnr("#")
  if last > 0 and last ~= closing and vim.bo[last].buflisted then
    return last
  end
  for _, info in ipairs(vim.fn.getbufinfo({ buflisted = 1 })) do
    if info.bufnr ~= closing then
      return info.bufnr
    end
  end
  return vim.api.nvim_create_buf(true, false)
end

-- Close a file but keep its splits open. Returns false if it has unsaved changes.
function M.close(buf)
  if vim.bo[buf].modified then
    return false
  end
  local replacement = next_buffer(buf)
  for _, win in ipairs(vim.fn.win_findbuf(buf)) do
    vim.api.nvim_win_set_buf(win, replacement)
  end
  if vim.api.nvim_buf_is_valid(buf) then
    vim.cmd.bdelete(buf)
  end
  return true
end

-- Close the current file, or Neovim if it is the last one. With { split = true }, close its splits too.
function M.close_current(opts)
  local buf = vim.api.nvim_get_current_buf()
  if not vim.bo[buf].buflisted then
    return vim.notify("Not a file", vim.log.levels.WARN)
  end
  if vim.bo[buf].modified then
    return vim.notify("Not closed: this file has unsaved changes", vim.log.levels.WARN)
  end
  if #vim.fn.getbufinfo({ buflisted = 1 }) == 1 then
    return vim.cmd.quitall()
  end
  if opts and opts.split then
    vim.cmd.bdelete(buf)
  else
    M.close(buf)
  end
end

-- Close several files, then say how many were kept because of unsaved changes
function M.close_many(bufs)
  local kept = 0
  for _, buf in ipairs(bufs) do
    if not M.close(buf) then
      kept = kept + 1
    end
  end
  if kept > 0 then
    vim.notify(("Kept %d with unsaved changes"):format(kept), vim.log.levels.WARN)
  end
end

function M.close_others()
  local current = vim.api.nvim_get_current_buf()
  local others = {}
  for _, info in ipairs(vim.fn.getbufinfo({ buflisted = 1 })) do
    if info.bufnr ~= current then
      table.insert(others, info.bufnr)
    end
  end
  M.close_many(others)
end

-- Close the tabs on one side of the current one: "left" or "right"
function M.close_side(side)
  local current = vim.api.nvim_get_current_buf()
  local left, right, passed = {}, {}, false
  for _, tab in ipairs(require("bufferline").get_elements().elements) do
    if tab.id == current then
      passed = true
    else
      table.insert(passed and right or left, tab.id)
    end
  end
  if passed then
    M.close_many(side == "left" and left or right)
  end
end

-- bufferline's own command for this discards unsaved changes
function M.close_unpinned()
  local bufs = {}
  require("bufferline.groups").action("ungrouped", function(tab)
    table.insert(bufs, tab.id)
  end)
  M.close_many(bufs)
end

return M
