return {
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    -- NvChad only lazy-loads on Toggle/Focus; the other commands would be
    -- "Not an editor command" until one of those ran.
    cmd = { "NvimTreeToggle", "NvimTreeFocus", "NvimTreeOpen", "NvimTreeFindFile", "NvimTreeFindFileToggle" },
    opts = {
      view = {
        width = 40,
      },
    },
  },
}
