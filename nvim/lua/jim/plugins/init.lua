local gh = function(repo)
  return "https://github.com/" .. repo
end

-- Parsers must match the plugin version, so update them together
vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(ev)
    if ev.data.spec.name == "nvim-treesitter" and ev.data.kind == "update" then
      require("nvim-treesitter").update()
    end
  end,
})

vim.pack.add({
  { src = gh("catppuccin/nvim"), name = "catppuccin" },
  { src = gh("nvim-mini/mini.icons") },
  { src = gh("nvim-lualine/lualine.nvim") },
  { src = gh("nvim-mini/mini.starter") },
  { src = gh("nvim-mini/mini.indentscope") },
  { src = gh("nvim-mini/mini.animate") },
  { src = gh("nvim-mini/mini.align") },
  { src = gh("nvim-mini/mini.diff") },
  { src = gh("lewis6991/gitsigns.nvim") },
  { src = gh("ibhagwan/fzf-lua") },
  { src = gh("nvim-lua/plenary.nvim") },
  { src = gh("MunifTanjim/nui.nvim") },
  { src = gh("nvim-neo-tree/neo-tree.nvim") },
  { src = gh("folke/which-key.nvim") },
  { src = gh("folke/noice.nvim") },
  { src = gh("folke/flash.nvim") },
  { src = gh("folke/todo-comments.nvim") },
  { src = gh("akinsho/bufferline.nvim") },
  { src = gh("nvim-mini/mini.pairs") },
  { src = gh("mason-org/mason.nvim") },
  { src = gh("neovim/nvim-lspconfig") },
  { src = gh("nvim-treesitter/nvim-treesitter") },
  { src = gh("saghen/blink.cmp"), version = vim.version.range("1.*") },
})

-- Order matters: ui sets the theme and icons that later plugins read
require("jim.plugins.ui")
require("jim.plugins.editor")
require("jim.plugins.coding")
require("jim.plugins.treesitter")
require("jim.plugins.files")
require("jim.plugins.git")

-- Last, so every plugin is already set up
require("jim.plugins.keymaps")
