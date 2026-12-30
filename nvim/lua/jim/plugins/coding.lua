require("blink.cmp").setup({
  keymap = { preset = "enter", ["<C-k>"] = false }, -- <C-k> stays "cursor up"; <C-s> shows parameters
})

-- Mason must run before vim.lsp.enable(), because it adds its tools to PATH
require("mason").setup()

vim.diagnostic.config({ virtual_text = true, severity_sort = true })
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(ev)
    local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))
    if client:supports_method("textDocument/inlayHint") then
      vim.lsp.inlay_hint.enable(true, { bufnr = ev.buf })
    end
  end,
})

-- SystemVerilog: slang_server handles navigation, verible only formats and checks style.
-- Without this, both would answer go to definition, references and rename.
vim.lsp.config("verible", {
  cmd = { "verible-verilog-ls", "--rules_config_search" }, -- reads .rules.verible_lint from the project
  on_init = function(client)
    local caps = client.server_capabilities
    caps.definitionProvider = nil
    caps.referencesProvider = nil
    caps.renameProvider = nil
    caps.hoverProvider = nil
    caps.documentSymbolProvider = nil
    caps.documentHighlightProvider = nil
    caps.diagnosticProvider = nil -- verible also pushes warnings; keeping both shows each one twice
  end,
})

-- Lua: teach the server about Neovim, so `vim` is not reported as undefined
vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      runtime = { version = "LuaJIT" },
      workspace = { checkThirdParty = false, library = { vim.env.VIMRUNTIME } },
    },
  },
})

vim.lsp.enable({ "slang_server", "verible", "clangd", "rust_analyzer", "basedpyright", "ruff", "gopls", "lua_ls" })
