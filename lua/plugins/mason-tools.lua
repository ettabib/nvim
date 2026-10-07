return {
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "williamboman/mason.nvim" },
    event = "VeryLazy",
    opts = {
      ensure_installed = {
        -- LSP
        "clangd",
        "pyright",
        "lua-language-server",
        -- Formatters
        "clang-format",
        "stylua",
        "ruff",
        -- Debug adapters
        "debugpy",
        "codelldb",
      },
      auto_update = false,
      run_on_start = true,
      start_delay = 3000,
    },
  },
}
