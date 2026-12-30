-- Leader keys must be set before any keymap or plugin loads
vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

local o = vim.o
o.mouse = "" -- keyboard only
o.number = true
o.relativenumber = true
o.cursorline = true
o.signcolumn = "yes:2" -- room for a git sign and a diagnostic sign
o.termguicolors = true
o.laststatus = 3
o.showmode = false
o.winborder = "rounded" -- border on floating windows
o.expandtab = true
o.shiftwidth = 2
o.tabstop = 2
o.softtabstop = 2
o.shiftround = true
o.smartindent = true
o.ignorecase = true
o.smartcase = true
o.wrap = false
o.fillchars = "eob: " -- hide the "~" marks after the last line
o.linebreak = true
o.scrolloff = 4
o.sidescrolloff = 8
o.splitright = true
o.splitbelow = true
o.splitkeep = "screen"
o.undofile = true
o.confirm = true
o.updatetime = 200
o.timeoutlen = 300
o.clipboard = vim.env.SSH_CONNECTION and "" or "unnamedplus"

-- .x files: linker script if MEMORY/SECTIONS appears near the top
vim.filetype.add({
  extension = {
    x = function(path, bufnr)
      local lines = vim.api.nvim_buf_get_lines(bufnr, 0, 100, false)
      if #lines <= 1 and vim.fn.filereadable(path) == 1 then
        lines = vim.fn.readfile(path, "", 100)
      end
      local head = table.concat(lines, "\n")
      if head:find("MEMORY") or head:find("SECTIONS") then
        return "ld"
      end
      return "rpcgen"
    end,
  },
})
