return {
  "OXY2DEV/markview.nvim",
  lazy = false,
  config = function()
    require("markview").setup({
      preview = {
        filetypes = { "markdown", "codecompanion", "codecompanion_chat_input" },
        ignore_buftypes = {},
      },
      markdown = {
        headings = {
          shift_width = 0,
          heading_1 = {
            sign = "",
            hl = "MarkviewHeading1"
          },
          heading_2 = {
            sign = "",
            hl = "MarkviewHeading2"
          },
          heading_3 = {
            sign = "",
            hl = "MarkviewHeading3"
          },
          heading_4 = {
            sign = "",
            hl = "MarkviewHeading4"
          },
          heading_5 = {
            sign = "",
            hl = "MarkviewHeading5"
          }
        },
        code_blocks = {
          pad_amount = 0,
          wrap = true,
          sign = false,
          style = "simple",
          label_direction = "right"
        },
        list_items = {
          shift_width = 0
        }
      }
    })

    vim.keymap.set("n", "<leader>mv", "<cmd>Markview toggle<cr>", {
      desc = "Toggle Markview Preview"
    })
  end,
}
