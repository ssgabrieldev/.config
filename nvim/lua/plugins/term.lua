return {
  "ssgabrieldev/term.nvim",
  lazy = false,
  config = function()
    local lazygit = { term = nil, win = nil }
    local term = require("term")

    term.setup({})

    vim.keymap.set({ "n", "t" }, "<leader>tn", function()
      term.new_window({ id = vim.v.count })
    end, { desc = "New terminal window", silent = true })
    vim.keymap.set({ "n", "t" }, "<leader>tt", function()
      term.toggle_windows()
    end, { desc = "Toggle terminals", silent = true })
    vim.keymap.set({ "n", "t" }, "<leader>to", function()
      term.open({ id = vim.v.count })
    end, { desc = "Open terminal", silent = true })
    vim.keymap.set({ "n", "t" }, "<leader>tp", function()
      term.pick()
    end, { desc = "Pick terminal", silent = true })
    vim.keymap.set({ "n", "t" }, "<leader>tg", function()
      if lazygit.term == nil then
        lazygit.term = require("term.terminal"):new({
          id = 1000,
          cmd = "lg",
          on_exit = function()
            lazygit.term = nil
          end
        })
      end

      if not lazygit.win then
        lazygit.win = require("term.window"):new()
      end

      ---@diagnostic disable-next-line: undefined-field
      lazygit.win:set_term(lazygit.term)
      ---@diagnostic disable-next-line: undefined-field
      lazygit.win:toggle()
    end, { desc = "Toggle Lazy Git", silent = true })
  end,
}
