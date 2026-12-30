vim.g.start_time = vim.uv.hrtime() -- for the start screen
vim.loader.enable()

require("jim.config.options")
require("jim.config.keymaps")
require("jim.config.autocmds")
require("jim.plugins")
