require("mini.pairs").setup()
require("mini.align").setup() -- provides ga and gA
require("flash").setup()

-- Match TODO: and TODO(name):, since the default only finds the first
require("todo-comments").setup({
  highlight = { pattern = [[.*<((KEYWORDS)%(\(.{-1,}\))?)\s*:]] },
  search = { pattern = [[\b(KEYWORDS)(\([^\)]+\))?\s*:]] },
})
