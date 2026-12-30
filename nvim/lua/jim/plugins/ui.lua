-- Order matters: theme, then icons, then lualine and bufferline
require("catppuccin").setup({ transparent_background = true })
vim.cmd.colorscheme("catppuccin-mocha")

require("mini.icons").setup()
require("mini.icons").mock_nvim_web_devicons()

require("lualine").setup(require("jim.plugins.statusline"))

require("jim.plugins.starter")
require("mini.indentscope").setup()
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "neo-tree", "ministarter", "help", "mason", "fzf" },
  callback = function(ev)
    vim.b[ev.buf].miniindentscope_disable = true
  end,
})

local off = { enable = false }
require("mini.animate").setup({ cursor = off, resize = off, open = off, close = off })

require("noice").setup({
  lsp = {
    override = {
      ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
      ["vim.lsp.util.stylize_markdown"] = true,
    },
  },
  presets = {
    bottom_search = true,
    command_palette = true,
    long_message_to_split = true,
    lsp_doc_border = true, -- noice ignores 'winborder' for the K and <C-s> boxes
  },
})

require("bufferline").setup({
  highlights = require("catppuccin.special.bufferline").get_theme(),
  options = {
    close_command = function(buf)
      require("jim.utils.buffer").close(buf) -- the default discards unsaved changes
    end,
    always_show_bufferline = false,
    diagnostics = "nvim_lsp",
    offsets = { { filetype = "neo-tree", text = "Files", highlight = "Directory", text_align = "left" } },
  },
})

require("which-key").setup({ preset = "helix" }) -- floating box at the bottom right, like LazyVim
require("which-key").add({
  { "<leader>b", group = "buffer" },
  { "<leader>c", group = "code" },
  { "<leader>f", group = "find" },
  { "<leader>g", group = "git" },
  { "<leader>gh", group = "hunks" },
  { "<leader>s", group = "search" },
})
