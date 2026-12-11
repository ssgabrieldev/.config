return {
  "olimorris/codecompanion.nvim",
  lazy = false,
  dependencies = {
    "nvim-lua/plenary.nvim",
    "rcarriga/nvim-notify",
    "saghen/blink.cmp",
    "OXY2DEV/markview.nvim",
  },
  config = function()
    local copilot_model = {
      name = "copilot",
      model = "gpt-4.1"
    }
    require("codecompanion").setup({
      display = {
        chat = {
          input = {
            layout = "split"
          }
        }
      },
      interactions = {
        chat = {
          adapter = copilot_model
        },
        inline = {
          adapter = copilot_model,
        },
        cmd = {
          adapter = copilot_model,
        }
      }
    })

    vim.keymap.set("n", "<leader>cc", "<cmd>CodeCompanionChat Toggle<cr>", {
      desc = "Code Companion Toggle Chat",
      silent = true
    })
  end,
}
