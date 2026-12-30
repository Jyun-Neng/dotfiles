require("neo-tree").setup({
  close_if_last_window = true, -- so :q on the last file closes Neovim too
  popup_border_style = "rounded",
  window = { mappings = { ["d"] = "trash" } },
  filesystem = {
    filtered_items = { never_show = { ".DS_Store" } }, -- not even when H shows hidden files
    follow_current_file = { enabled = true }, -- the sidebar jumps to the file you open
    bind_to_cwd = true, -- the sidebar and the working folder are always the same
    cwd_target = { sidebar = "global", current = "global" },
  },
})
local sidebar = require("jim.utils.sidebar")
vim.api.nvim_create_autocmd("BufEnter", {
  callback = vim.schedule_wrap(sidebar.follow),
})

require("fzf-lua").setup({})
