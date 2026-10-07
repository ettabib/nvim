-- fjson (FracturedJson) isn't in the Mason registry: install its npm package
-- and link the wrapper from this repo's bin/ into ~/.local/bin when missing.
local function ensure_fjson()
  if vim.fn.executable "npm" == 0 then
    return
  end
  local uv = vim.uv
  local data = vim.fn.expand "~/.local/share/fjson"
  local bin = vim.fn.expand "~/.local/bin/fjson"

  if not uv.fs_stat(bin) then
    vim.fn.mkdir(vim.fn.fnamemodify(bin, ":h"), "p")
    uv.fs_symlink(vim.fn.stdpath "config" .. "/bin/fjson", bin)
  end

  if not uv.fs_stat(data .. "/node_modules/fracturedjsonjs") then
    vim.fn.mkdir(data, "p")
    vim.system({ "npm", "install", "--prefix", data, "fracturedjsonjs@^5.1.0" }, {}, function(res)
      vim.schedule(function()
        if res.code == 0 then
          vim.notify("fjson: installed fracturedjsonjs", vim.log.levels.INFO)
        else
          vim.notify("fjson: npm install failed\n" .. res.stderr, vim.log.levels.ERROR)
        end
      end)
    end)
  end
end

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
    config = function(_, opts)
      require("mason-tool-installer").setup(opts)
      ensure_fjson()
    end,
  },
}
