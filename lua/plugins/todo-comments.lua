return {
  {
    "folke/todo-comments.nvim",
    event = { "BufReadPost", "BufNewFile" },
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {
      signs = true,
      keywords = {
        FIX = { icon = " ", color = "error", alt = { "FIXME", "BUG", "ISSUE" } },
        TODO = { icon = " ", color = "info" },
        HACK = { icon = " ", color = "warning" },
        WARN = { icon = " ", color = "warning", alt = { "WARNING", "XXX" } },
        PERF = { icon = " ", alt = { "OPTIM", "PERFORMANCE", "OPTIMIZE" } },
        SAFETY = { icon = " ", color = "warning" },
        NOTE = { icon = " ", color = "hint", alt = { "INFO" } },
        TEST = { icon = "⏲ ", color = "test", alt = { "TESTING", "PASSED", "FAILED" } },
      },
      highlight = {
        pattern = [[.*<(KEYWORDS)\s*(\([^)]*\))?:]], -- match TODO(simon):
      },
      search = {
        pattern = [[\b(KEYWORDS)(\([^)]*\))?:]],
      },
    },
    keys = {
      { "<leader>xt", "<cmd>TodoTrouble<cr>", desc = "TODOs in Trouble" },
      { "<leader>ft", "<cmd>TodoTelescope<cr>", desc = "Find TODOs" },
      { "]o", function() require("todo-comments").jump_next() end, desc = "Next todo" },
      { "[o", function() require("todo-comments").jump_prev() end, desc = "Prev todo" },
    },
  },
}
