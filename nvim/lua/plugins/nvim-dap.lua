return {
  "mfussenegger/nvim-dap",
  lazy = false,
  dependencies = {
    "rcarriga/nvim-notify",
  },
  config = function()
    local js_debugger = { "pwa-chrome", "pwa-node" }

    vim.fn.sign_define("DapBreakpoint", { text = "", texthl = "", linehl = "", numhl = "" })
    vim.fn.sign_define("DapBreakpointRejected", { text = "", texthl = "", linehl = "", numhl = "" })

    for _, debugger in ipairs(js_debugger) do
      require("dap").adapters[debugger] = function(cb, config)
        if config.preLaunchTask then
          vim.fn.system(config.preLaunchTask)
        end

        cb({
          type = "server",
          host = "localhost",
          port = "${port}",
          protocol = "inspector",
          executable = {
            command = "js-debug-adapter",
            args = { "${port}" },
          }
        })
      end
    end

    require("dap").adapters.firefox = function(cb, config)
      if config.preLaunchTask then
        vim.fn.system(config.preLaunchTask)
      end

      cb({
        type = "executable",
        command = "firefox-debug-adapter",
      })
    end

    require("dap").listeners.before.attach.dapui_config = function()
      vim.notify("Debugger attatched", "info")
    end
    require("dap").listeners.before.launch.dapui_config = function()
      vim.notify("Debugger launched", "info")
    end
    require("dap").listeners.before.event_exited.dapui_config = function()
      vim.notify("Debugger exited", "info")
    end

    vim.keymap.set("n", "<leader>db", function()
      require("dap").toggle_breakpoint()
    end, { desc = "DAP: Toggle Breakpoint" })
    vim.keymap.set("n", "<leader>de", function()
      require("dap").terminate({
        on_done = function()
          vim.notify("Debugger terminated", "info")
        end,
      })
    end, { desc = "DAP: Terminate" })
    vim.keymap.set("n", "<leader>dr", function()
      require("dap").continue()
    end, { desc = "DAP: Continue/Start" })
    vim.keymap.set({ "n", "v" }, "<leader>dh", function()
      require("dap.ui.widgets").hover(nil, { border = vim.g.border_style or "rounded" })
    end, { desc = "DAP: Hover Expression" })
  end,
}
