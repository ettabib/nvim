return {
  {
    "tpope/vim-fugitive",
    cmd = { "Git", "G", "Gdiffsplit", "Gvdiffsplit", "Gread", "Gwrite", "Gclog", "GBrowse", "Gblame" },
    keys = {
      { "<leader>gs", "<cmd>Git<cr>", desc = "Git: status" },
      { "<leader>gb", "<cmd>Git blame<cr>", desc = "Git: blame" },
      { "<leader>gl", "<cmd>Git log --oneline --graph --decorate -50<cr>", desc = "Git: log graph" },
      { "<leader>gd", "<cmd>Gvdiffsplit<cr>", desc = "Git: vertical diff vs index" },
      { "<leader>gD", "<cmd>Gvdiffsplit HEAD<cr>", desc = "Git: vertical diff vs HEAD" },
      { "<leader>gw", "<cmd>Gwrite<cr>", desc = "Git: stage current file" },
      { "<leader>gr", "<cmd>Gread<cr>", desc = "Git: checkout current file" },
    },
  },

  {
    "sindrets/diffview.nvim",
    cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory", "DiffviewToggleFiles", "DiffviewRefresh" },
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {
      enhanced_diff_hl = true,
      view = {
        merge_tool = { layout = "diff3_mixed" },
      },
    },
    keys = {
      { "<leader>gv", "<cmd>DiffviewOpen<cr>", desc = "Diffview: open" },
      { "<leader>gV", "<cmd>DiffviewClose<cr>", desc = "Diffview: close" },
      { "<leader>gh", "<cmd>DiffviewFileHistory %<cr>", desc = "Diffview: file history" },
      { "<leader>gH", "<cmd>DiffviewFileHistory<cr>", desc = "Diffview: branch history" },
    },
  },
}
