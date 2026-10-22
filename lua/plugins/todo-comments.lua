return {
  "folke/todo-comments.nvim",
  -- load on buffer read so tags are highlighted without pressing a key first
  event = { "BufReadPost", "BufNewFile" },
  dependencies = { "nvim-lua/plenary.nvim" },
  opts = {
    keywords = {
      PERF = { icon = "⚡", color = "warning", alt = { "OPTIMIZE" } },
      SAFETY = { icon = "🛡️", color = "hint" },
      HACK = { icon = " ", color = "warning" },
      FIXME = { icon = " ", color = "error", alt = { "FIX", "BUG" } },
      TODO = { icon = " ", color = "info" },
    },
  },
  keys = {
    -- Global search via Telescope (all keywords, SAFETY included)
    { "<leader>ft", "<cmd>TodoTelescope<cr>", desc = "Find TODOs / FIXMEs" },
    -- Quick navigation between tags
    { "]t", function() require("todo-comments").jump_next() end, desc = "Next TODO" },
    { "[t", function() require("todo-comments").jump_prev() end, desc = "Previous TODO" },
  },
}
