return {
  "projekt0n/github-nvim-theme",
  lazy = false,
  priority = 1000,
  config = function()
    require("github-theme").setup({
      options = {
        transparent = true,
        terminal_colors = false
      },
      groups = {
        all = {
          CursorLine = false
        }
      }
    })

    vim.cmd("colorscheme github_dark_default")
  end,
}
