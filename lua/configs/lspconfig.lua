require("nvchad.configs.lspconfig").defaults()

local servers = { "html", "cssls", "gopls", "js-debug-adapter", "rust_analyzer" }

vim.lsp.config("gopls", {
  settings = {
    gopls = {
      staticcheck = true,
      analyses = {
        unusedparams = true,
        nilness = true,
        unusedwrite = true,
      },
    },
  },
})

vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers
