return {
  "igorlfs/nvim-dap-view",
  lazy = false,
  dependencies = {
    "mfussenegger/nvim-dap",
    "nvim-neotest/nvim-nio",
  },
  config = function()
    local build_title = function(title, icon)
      return function(width)
        if width <= 118 then
          return icon
        end

        return title
      end
    end

    require("dap-view").setup({
      winbar = {
        default_section = "watches",
        sections = { "watches", "scopes", "exceptions", "breakpoints", "threads", "repl", "console" },
        controls = { enabled = true },
        base_sections = {
          breakpoints = { label = build_title("Breakpoints", ""), keymap = "B" },
          scopes = { label = build_title("Scopes", "󰭳"), keymap = "S" },
          exceptions = { label = build_title("Exceptions", "󱈸"), keymap = "E" },
          watches = { label = build_title("Watches", "󰈈"), keymap = "W" },
          threads = { label = build_title("Threads", ""), keymap = "T" },
          repl = { label = build_title("REPL", ""), keymap = "R" },
          sessions = { label = build_title("Sessions", "󰭳"), keymap = "K" },
          console = { label = build_title("Console", ""), keymap = "C" },
        },
      }
    })

    vim.keymap.set("n", "<leader>du", function()
      require("dap-view").toggle()
    end, { desc = "Debugger toggle ui" })
    vim.keymap.set({ "n", "v" }, "<leader>dw", function()
      require("dap-view").add_expr()
    end, { desc = "Debugger add expression" })
  end,
}
