-- Better highlighting. Neovim already includes C, Lua and Markdown; these languages need a parser.
local parsers = { "systemverilog", "rust", "python", "go", "linkerscript" }

local treesitter = require("nvim-treesitter")

-- Check both halves, because quitting during an install can leave a parser without its highlighting rules
local has_parser, has_rules = treesitter.get_installed("parsers"), treesitter.get_installed("queries")
local missing = vim.tbl_filter(function(name)
  return not (vim.list_contains(has_parser, name) and vim.list_contains(has_rules, name))
end, parsers)
if #missing > 0 then
  if vim.fn.executable("tree-sitter") == 1 then
    treesitter.install(missing, { force = true })
  else
    vim.notify("Better highlighting needs: brew install tree-sitter-cli", vim.log.levels.WARN)
  end
end

-- These indent rules find comments and strings through Vim's older highlighting, so it stays on underneath
local keep_syntax = { rust = true, python = true, ld = true }

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "c", "systemverilog", "verilog", "rust", "python", "go", "ld" },
  callback = function(ev)
    local lang = vim.treesitter.language.get_lang(ev.match)
    -- Until a language is fully installed, the older highlighting stays
    local ready = vim.treesitter.language.add(lang) and vim.treesitter.query.get(lang, "highlights")
    if not ready then
      return
    end
    vim.treesitter.start(ev.buf, lang)
    if keep_syntax[ev.match] then
      vim.bo[ev.buf].syntax = "ON"
    end
  end,
})
