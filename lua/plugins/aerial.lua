return {
  {
    "stevearc/aerial.nvim",
    cmd = { "AerialToggle", "AerialOpen", "AerialNavToggle" },
    opts = {
      backends = { "lsp", "treesitter", "markdown", "man" },
      layout = {
        max_width = { 50, 0.3 },
        min_width = 28,
        default_direction = "right",
        placement = "edge",
      },
      attach_mode = "global",
      filter_kind = false, -- show all kinds; C++ has many
      show_guides = true,
      autojump = true,
      highlight_on_jump = 200,
      keymaps = {
        ["<CR>"] = "actions.jump",
        ["o"] = "actions.jump",
        ["q"] = "actions.close",
      },
    },
    keys = {
      { "<leader>o", "<cmd>AerialToggle!<cr>", desc = "Aerial: toggle outline" },
      { "<leader>O", "<cmd>AerialNavToggle<cr>", desc = "Aerial: nav window" },
      { "{", "<cmd>AerialPrev<cr>", desc = "Aerial: prev symbol" },
      { "}", "<cmd>AerialNext<cr>", desc = "Aerial: next symbol" },
    },
  },
}
