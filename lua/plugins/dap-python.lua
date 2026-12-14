return {
  {
    "mfussenegger/nvim-dap-python",
    dependencies = { "mfussenegger/nvim-dap" },
    ft = "python",
    config = function()
      local dap_python = require("dap-python")
      -- Debuggee interpreter: nearest .venv upward from cwd, else system python3.
      -- Project-specific launch configs live in <project>/.vscode/launch.json.
      local function project_python()
        local venv = vim.fs.find(".venv", { upward = true, type = "directory", path = vim.fn.getcwd() })[1]
        if venv and vim.fn.executable(venv .. "/bin/python") == 1 then
          return venv .. "/bin/python"
        end
        return vim.fn.exepath("python3")
      end
      local photon_python = project_python()
      -- debugpy itself comes from Mason.
      local debugpy_python = vim.fn.expand("~/.local/share/nvim/mason/packages/debugpy/venv/bin/python")

      dap_python.setup(debugpy_python)
      dap_python.test_runner = "pytest"

      local dap = require("dap")
      local synthetic_root = "/home/simo/workspace/items/etft/sythetic_data"
      local repo_root = vim.fn.expand("~/src/etftTrading")

      local etft_configs = {
        {
          name = "etft: engine strategy mode (SOXX, 3 dates)",
          type = "python",
          request = "launch",
          pythonPath = photon_python,
          program = repo_root .. "/scripts/run_engine_synthetic.py",
          args = {
            "--mode", "strategy",
            "--symbols", "SOXX",
            "--dates", "2025-03-13,2025-03-14,2025-03-17",
            "--log-level", "WARNING",
          },
          env = { ETFT_MARKET_DATA_ROOT = synthetic_root },
          cwd = repo_root,
          console = "integratedTerminal",
        },
        {
          name = "etft: engine simulation mode (SOXX, 2025-03-17)",
          type = "python",
          request = "launch",
          pythonPath = photon_python,
          program = repo_root .. "/scripts/run_engine_synthetic.py",
          args = {
            "--mode", "simulation",
            "--symbols", "SOXX",
            "--dates", "2025-03-17",
            "--log-level", "WARNING",
          },
          env = { ETFT_MARKET_DATA_ROOT = synthetic_root },
          cwd = repo_root,
          console = "integratedTerminal",
        },
        {
          name = "etft: fit (SOXX/AAPL, IS+OOS)",
          type = "python",
          request = "launch",
          pythonPath = photon_python,
          program = repo_root .. "/scripts/run_fit_synthetic.py",
          args = {
            "--symbols", "SOXX,AAPL",
            "--fit-dates", "2025-03-13,2025-03-14",
            "--sim-dates", "2025-03-17",
            "--log-level", "WARNING",
          },
          env = { ETFT_MARKET_DATA_ROOT = synthetic_root },
          cwd = repo_root,
          console = "integratedTerminal",
        },
        {
          name = "etft: current file (custom args)",
          type = "python",
          request = "launch",
          pythonPath = photon_python,
          program = "${file}",
          args = function()
            local raw = vim.fn.input("Args: ")
            if raw == "" then return {} end
            return vim.split(raw, " ", { trimempty = true })
          end,
          env = { ETFT_MARKET_DATA_ROOT = synthetic_root },
          cwd = repo_root,
          console = "integratedTerminal",
        },
      }

      dap.configurations.python = vim.list_extend(etft_configs, dap.configurations.python or {})

    end,
  },
}
