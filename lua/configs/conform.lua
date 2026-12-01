local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    go = {"goimports"},
    -- css = { "prettier" },
    -- html = { "prettier" },
  },

  -- absolute path so it works even when nvim is launched with a PATH that
  -- lacks ~/go/bin (GUI launchers, old terminals)
  formatters = {
    goimports = { command = vim.fn.expand "~/go/bin/goimports" },
  },

  format_on_save = {
    -- These options will be passed to conform.format()
    timeout_ms = 500,
    lsp_fallback = true,
  },
}

return options
