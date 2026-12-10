return {
  "rcarriga/nvim-notify",
  lazy = false,
  config = function()
    require("notify").setup({
      stages = "static",
      timeout = 5000,
      top_down = false,
      render = "wrapped-default",
      on_open = function(win)
        local buf = vim.api.nvim_win_get_buf(win)
        vim.api.nvim_buf_set_option(buf, "filetype", "notify")
        vim.api.nvim_win_set_config(win, {
          focusable = false,
          border = vim.g.border_style,
        })
      end
    })

    vim.notify = require("notify")

    vim.keymap.set("n", "<leader>nc", function()
      require("notify").dismiss()
    end, { desc = "Close notifications", silent = true })
  end,
}
