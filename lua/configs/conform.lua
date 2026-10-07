local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    cpp = { "clang-format" },
    c = { "clang-format" },
    python = { "ruff_organize_imports", "ruff_format" },
    json = { "fjson" },
    jsonc = { "fjson" },
    -- css = { "prettier" },
    -- html = { "prettier" },
  },

  formatters = {
    fjson = { command = "fjson", stdin = true },
  },

  -- format_on_save = {
  --   -- These options will be passed to conform.format()
  --   timeout_ms = 500,
  --   lsp_fallback = true,
  -- },
}

return options
