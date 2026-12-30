local M = {}
local map = vim.keymap.set

-- Tabs, in the order shown on screen
map("n", "<S-h>", "<cmd>BufferLineCyclePrev<CR>", { desc = "Previous tab" })
map("n", "<S-l>", "<cmd>BufferLineCycleNext<CR>", { desc = "Next tab" })
map("n", "[b", "<cmd>BufferLineCyclePrev<CR>", { desc = "Previous tab" })
map("n", "]b", "<cmd>BufferLineCycleNext<CR>", { desc = "Next tab" })
map("n", "[B", "<cmd>BufferLineMovePrev<CR>", { desc = "Move tab left" })
map("n", "]B", "<cmd>BufferLineMoveNext<CR>", { desc = "Move tab right" })
map("n", "<leader>bj", "<cmd>BufferLinePick<CR>", { desc = "Pick a tab" })
map("n", "<leader>bp", "<cmd>BufferLineTogglePin<CR>", { desc = "Pin or unpin tab" })
map("n", "<leader>bP", function()
  require("jim.utils.buffer").close_unpinned()
end, { desc = "Close unpinned tabs" })
map("n", "<leader>bl", function()
  require("jim.utils.buffer").close_side("left")
end, { desc = "Close tabs to the left" })
map("n", "<leader>br", function()
  require("jim.utils.buffer").close_side("right")
end, { desc = "Close tabs to the right" })

-- Editing
map({ "n", "x", "o" }, "s", function()
  require("flash").jump()
end, { desc = "Flash jump" })
map("x", "<CR>", "ga", { remap = true, desc = "Align" })

-- mini.pairs: keep 4'b0, '0 and `define intact
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "systemverilog", "verilog" },
  callback = function(ev)
    map("i", "'", "'", { buf = ev.buf })
    map("i", "`", "`", { buf = ev.buf })
  end,
})

-- Files and search
map("n", "<leader>e", function()
  require("jim.utils.sidebar").toggle()
end, { desc = "File explorer" })
map("n", "<leader><space>", "<cmd>FzfLua files<CR>", { desc = "Find files" })
map("n", "<leader>/", "<cmd>FzfLua live_grep<CR>", { desc = "Search text" })
map("n", "<leader>,", "<cmd>FzfLua buffers<CR>", { desc = "Open buffers" })
map("n", "<leader>fr", "<cmd>FzfLua oldfiles<CR>", { desc = "Recent files" })
map("n", "<leader>sh", "<cmd>FzfLua helptags<CR>", { desc = "Help" })
map("n", "<leader>st", "<cmd>TodoFzfLua<CR>", { desc = "Todo comments" })
map("n", "<leader>sk", "<cmd>FzfLua keymaps<CR>", { desc = "Keymaps" })

map("n", "]t", function()
  require("todo-comments").jump_next()
end, { desc = "Next todo comment" })
map("n", "[t", function()
  require("todo-comments").jump_prev()
end, { desc = "Previous todo comment" })

-- Git
map("n", "<leader>gho", function()
  require("mini.diff").toggle_overlay(0)
end, { desc = "Inline diff (whole file)" })

-- Called by gitsigns for each file it attaches to
function M.gitsigns(buf)
  local gs = require("gitsigns")
  local function m(mode, lhs, rhs, desc)
    map(mode, lhs, rhs, { buf = buf, desc = desc })
  end
  m("n", "]h", function()
    gs.nav_hunk("next")
  end, "Next hunk")
  m("n", "[h", function()
    gs.nav_hunk("prev")
  end, "Previous hunk")
  m({ "n", "x" }, "<leader>ghs", ":Gitsigns stage_hunk<CR>", "Stage/unstage hunk")
  m({ "n", "x" }, "<leader>ghr", ":Gitsigns reset_hunk<CR>", "Reset hunk")
  m("n", "<leader>ghp", gs.preview_hunk_inline, "Preview hunk inline")
  m("n", "<leader>ghb", function()
    gs.blame_line({ full = true })
  end, "Blame line")
  m("n", "<leader>ghB", gs.blame, "Blame buffer")
  m("n", "<leader>ghl", gs.toggle_current_line_blame, "Toggle inline blame")
  m("n", "<leader>ghd", gs.diffthis, "Diff this file")
  m({ "o", "x" }, "ih", ":<C-U>Gitsigns select_hunk<CR>", "Select hunk")
end

return M
