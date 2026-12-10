return {
  "williamboman/mason.nvim",
  lazy = false,
  config = function()
    require("mason").setup({ ui = { border = vim.g.border_style } })
  end,
}
