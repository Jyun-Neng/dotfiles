local M = {}

local start_dir = vim.fn.getcwd() -- the folder Neovim was started in
local last_file

local function current_file()
  local name = vim.api.nvim_buf_get_name(0)
  if vim.bo.buftype == "" and vim.uv.fs_stat(name) then
    return vim.fs.normalize(name)
  end
end

local function state()
  return require("neo-tree.sources.manager").get_state("filesystem")
end

local function is_open()
  return require("neo-tree.ui.renderer").window_exists(state())
end

-- The folder a file belongs to: the working folder if the file is inside it,
-- else the folder Neovim started in, else the file's git project, else its own folder
local function root_for(file)
  for _, dir in ipairs({ vim.fn.getcwd(), start_dir }) do
    if vim.fs.relpath(dir, file) then
      return dir
    end
  end
  return vim.fs.root(file, ".git") or vim.fs.dirname(file)
end

local function show(action, file)
  local cwd = vim.fn.getcwd()
  local inside = file and vim.fs.relpath(cwd, file)
  require("neo-tree.command").execute({
    action = action,
    dir = cwd,
    reveal = false,
    reveal_file = inside and file or nil,
  })
end

function M.toggle()
  if is_open() then
    return require("neo-tree.command").execute({ action = "close" })
  end
  show("focus", current_file())
end

-- Move the working folder to the project of the file you open, so the sidebar and searches stay together.
-- Only runs when the file changes, so a manual :cd is kept until you open another file.
function M.follow()
  local file = current_file()
  if not file or file == last_file then
    return
  end
  last_file = file
  local root = root_for(file)
  if root ~= vim.fn.getcwd() then
    vim.api.nvim_set_current_dir(root)
    if is_open() then
      show("show", file)
    end
  end
end

return M
