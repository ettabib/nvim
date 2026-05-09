return {
  {
    "p00f/clangd_extensions.nvim",
    ft = { "c", "cpp", "objc", "objcpp", "cuda" },
    opts = {
      inlay_hints = {
        inline = vim.fn.has("nvim-0.10") == 1,
        only_current_line = false,
        show_parameter_hints = true,
        parameter_hints_prefix = "<- ",
        other_hints_prefix = "=> ",
      },
      ast = {
        role_icons = {
          type = "",
          declaration = "",
          expression = "",
          specifier = "",
          statement = "",
          ["template argument"] = "",
        },
      },
      memory_usage = { border = "rounded" },
      symbol_info = { border = "rounded" },
    },
    keys = {
      { "<leader>uh", "<cmd>ClangdSwitchSourceHeader<cr>", desc = "Clangd: switch source/header" },
      { "<leader>ut", "<cmd>ClangdTypeHierarchy<cr>", desc = "Clangd: type hierarchy" },
      { "<leader>us", "<cmd>ClangdSymbolInfo<cr>", desc = "Clangd: symbol info" },
      { "<leader>um", "<cmd>ClangdMemoryUsage<cr>", desc = "Clangd: memory usage" },
    },
  },
}
