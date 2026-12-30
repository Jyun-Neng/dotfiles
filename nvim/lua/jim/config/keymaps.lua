local map = vim.keymap.set

-- Insert mode: Ctrl + h/j/k/l moves the cursor, matching h/j/k/l in normal mode.
-- <C-s> is left alone on purpose: Neovim uses it to show function parameters.
map("i", "<C-h>", "<Left>", { desc = "Left" })
map("i", "<C-j>", "<Down>", { desc = "Down" })
map("i", "<C-k>", "<Up>", { desc = "Up" })
map("i", "<C-l>", "<Right>", { desc = "Right" })

-- Windows
map("n", "<C-h>", "<C-w>h", { desc = "Left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Right window" })

-- Files ("buffers"). Nothing here closes a file that has unsaved changes.
map("n", "<leader>bb", "<cmd>e #<CR>", { desc = "Last used file" })
map("n", "<leader>`", "<cmd>e #<CR>", { desc = "Last used file" })
map("n", "<leader>bd", function()
  require("jim.utils.buffer").close_current()
end, { desc = "Close file" })
map("n", "<leader>bD", function()
  require("jim.utils.buffer").close_current({ split = true })
end, { desc = "Close file and split" })
map("n", "<leader>bo", function()
  require("jim.utils.buffer").close_others()
end, { desc = "Close other files" })

-- <C-l> normally clears extra cursors, but it is the window key here
map("n", "<Esc>", function()
  vim.cmd.nohlsearch()
  local ns = vim.api.nvim_create_namespace("nvim.multicursor")
  vim.api.nvim_buf_clear_namespace(0, ns, 0, -1)
end, { desc = "Clear search and extra cursors" })

map("n", "<A-j>", "<cmd>move .+1<CR>==", { desc = "Move line down" })
map("n", "<A-k>", "<cmd>move .-2<CR>==", { desc = "Move line up" })
map("x", "<A-j>", ":move '>+1<CR>gv=gv", { desc = "Move selection down" })
map("x", "<A-k>", ":move '<-2<CR>gv=gv", { desc = "Move selection up" })

-- LSP and diagnostics (built in)
map({ "n", "x" }, "<leader>cf", vim.lsp.buf.format, { desc = "Format" })
map("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Line diagnostics" })
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(ev)
    map("n", "gd", vim.lsp.buf.definition, { buf = ev.buf, desc = "Go to definition" })
  end,
})

-- Git
map("n", "<leader>gg", function()
  require("jim.utils.lazygit").open()
end, { desc = "Lazygit" })
