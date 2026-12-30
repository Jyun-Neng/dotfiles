require("gitsigns").setup({
  sign_priority = 100, -- stay visible when a line has several diagnostics
  on_attach = function(buf)
    require("jim.plugins.keymaps").gitsigns(buf)
  end,
})

-- mini.diff only provides the whole-file inline diff; gitsigns owns signs and keys
require("mini.diff").setup({
  view = { style = "sign", signs = { add = "", change = "", delete = "" }, priority = 0 },
  mappings = {
    apply = "",
    reset = "",
    textobject = "",
    goto_first = "",
    goto_prev = "",
    goto_next = "",
    goto_last = "",
  },
})
