return {
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "rcarriga/nvim-dap-ui",
      "nvim-neotest/nvim-nio",
      "theHamsta/nvim-dap-virtual-text",
    },
    keys = {
      { "<F5>", function() require("dap").continue() end, desc = "DAP: continue" },
      { "<F10>", function() require("dap").step_over() end, desc = "DAP: step over" },
      { "<F11>", function() require("dap").step_into() end, desc = "DAP: step into" },
      { "<F12>", function() require("dap").step_out() end, desc = "DAP: step out" },
      { "<leader>db", function() require("dap").toggle_breakpoint() end, desc = "DAP: breakpoint" },
      { "<leader>dB", function() require("dap").set_breakpoint(vim.fn.input("Condition: ")) end, desc = "DAP: cond breakpoint" },
      { "<leader>du", function() require("dapui").toggle() end, desc = "DAP: toggle UI" },
      { "<leader>de", function() require("dapui").eval(vim.fn.input("Eval: ")) end, desc = "DAP: eval" },
      { "<leader>dr", function() require("dap").repl.open() end, desc = "DAP: repl" },
      { "<leader>ds", function() require("dap").terminate() end, desc = "DAP: stop" },
      { "<leader>dk", function() require("dapui").eval() end, mode = { "n", "v" }, desc = "DAP: hover eval" },
    },
    config = function()
      local dap = require("dap")
      local dapui = require("dapui")

      -- gdb 14+ supports DAP natively via --interpreter=dap (Linux default).
      dap.adapters.gdb = {
        type = "executable",
        command = "gdb",
        args = { "--interpreter=dap", "--eval-command", "set print pretty on" },
      }

      -- Uncomment after `sudo apt install lldb-18` if you prefer lldb.
      -- dap.adapters.lldb = {
      --   type = "executable",
      --   command = "/usr/bin/lldb-dap-18",
      --   name = "lldb",
      -- }

      local last_program = vim.fn.getcwd() .. "/build/debug/photon"
      local last_args = "config/commands/dev/trading.json"

      local function pick_config()
        local co = coroutine.running()
        local ok, pickers = pcall(require, "telescope.pickers")
        if not ok then
          return vim.fn.input("Args: ", last_args)
        end
        local finders = require("telescope.finders")
        local conf = require("telescope.config").values
        local actions = require("telescope.actions")
        local action_state = require("telescope.actions.state")

        local configs = vim.fn.globpath(vim.fn.getcwd() .. "/config", "**/*.json", false, true)
        for i, path in ipairs(configs) do
          configs[i] = vim.fn.fnamemodify(path, ":.")
        end

        pickers.new({}, {
          prompt_title = "Debug Config",
          finder = finders.new_table({ results = configs }),
          sorter = conf.generic_sorter({}),
          attach_mappings = function(buf, _)
            actions.select_default:replace(function()
              actions.close(buf)
              local sel = action_state.get_selected_entry()
              if sel then last_args = sel[1] end
              coroutine.resume(co, last_args)
            end)
            actions.close:enhance({
              post = function()
                if coroutine.status(co) == "suspended" then
                  coroutine.resume(co, last_args)
                end
              end,
            })
            return true
          end,
        }):find()

        return coroutine.yield()
      end

      dap.configurations.cpp = {
        {
          name = "Launch Photon (gdb)",
          type = "gdb",
          request = "launch",
          cwd = "${workspaceFolder}",
          stopAtBeginningOfMainSubprogram = false,
          program = function()
            local input = vim.fn.input("Path to executable: ", last_program, "file")
            if input ~= "" then last_program = input end
            return last_program
          end,
          args = function()
            local chosen = pick_config()
            return { chosen }
          end,
        },
      }
      dap.configurations.c = dap.configurations.cpp

      dapui.setup({
        layouts = {
          {
            elements = {
              { id = "scopes", size = 0.50 },
              { id = "breakpoints", size = 0.25 },
              { id = "stacks", size = 0.25 },
            },
            size = 0.35,
            position = "left",
          },
          {
            elements = { { id = "repl", size = 1.0 } },
            size = 0.35,
            position = "bottom",
          },
        },
      })

      require("nvim-dap-virtual-text").setup({
        commented = true,
        virt_text_pos = "eol",
      })

      dap.listeners.after.event_initialized["dapui"] = function() dapui.open() end
      dap.listeners.before.event_terminated["dapui"] = function() dapui.close() end
      dap.listeners.before.event_exited["dapui"] = function() dapui.close() end
    end,
  },
}
