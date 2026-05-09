return {
  {
    "nvim-treesitter/nvim-treesitter-context",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
      max_lines = 4,
      multiline_threshold = 1,
      trim_scope = "outer",
      mode = "cursor",
      separator = nil,
    },
    keys = {
      {
        "<leader>uc",
        function() require("treesitter-context").toggle() end,
        desc = "TS context: toggle",
      },
      {
        "[t",
        function() require("treesitter-context").go_to_context(vim.v.count1) end,
        desc = "TS context: jump up",
      },
    },
  },
}
