return {
  {
    "mfussenegger/nvim-dap-python",
    dependencies = { "mfussenegger/nvim-dap" },
    ft = "python",
    config = function()
      local dap_python = require("dap-python")
      local photon_python = "/home/simo/opt/miniforge3/envs/photon/bin/python"

      dap_python.setup(photon_python)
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
