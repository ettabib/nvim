return {
  {
    "folke/trouble.nvim",
    cmd = { "Trouble" },
    opts = {
      focus = true,
      auto_close = true,
      modes = {
        diagnostics = { auto_open = false },
        symbols = { win = { position = "right", size = 0.25 } },
      },
    },
    keys = {
      { "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Trouble: workspace diagnostics" },
      { "<leader>xb", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Trouble: buffer diagnostics" },
      { "<leader>xq", "<cmd>Trouble qflist toggle<cr>", desc = "Trouble: quickfix" },
      { "<leader>xl", "<cmd>Trouble loclist toggle<cr>", desc = "Trouble: loclist" },
      { "<leader>xs", "<cmd>Trouble symbols toggle<cr>", desc = "Trouble: symbols" },
      { "<leader>xr", "<cmd>Trouble lsp toggle<cr>", desc = "Trouble: LSP refs/defs" },
      { "]x", function() require("trouble").next({ skip_groups = true, jump = true }) end, desc = "Trouble: next" },
      { "[x", function() require("trouble").prev({ skip_groups = true, jump = true }) end, desc = "Trouble: prev" },
    },
  },
}
