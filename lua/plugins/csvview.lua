return {
  {
    "hat0uma/csvview.nvim",
    ft = { "csv", "tsv" },
    cmd = { "CsvViewEnable", "CsvViewDisable", "CsvViewToggle", "CsvViewInfo" },
    opts = {
      view = {
        display_mode = "border",
        sticky_columns = { enabled = true, count = 1 },
      },
    },
    config = function(_, opts)
      local csvview = require "csvview"
      csvview.setup(opts)
      local enable = function(args)
        vim.opt_local.wrap = false
        if not csvview.is_enabled(args.buf) then
          csvview.enable(args.buf)
        end
      end
      vim.api.nvim_create_autocmd("FileType", { pattern = { "csv", "tsv" }, callback = enable })
      enable { buf = vim.api.nvim_get_current_buf() }
    end,
  },
}
