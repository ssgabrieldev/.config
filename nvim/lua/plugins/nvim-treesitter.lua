return {
  "nvim-treesitter/nvim-treesitter",
  lazy = false,
  config = function()
    require("nvim-treesitter").setup({
      install_dir = vim.fn.stdpath("data") .. "/site",
      highlight = {
        enable = true,
        use_languagetree = true,
      },
      ident = {
        enable = true,
      },
      fold = {
        enable = true
      }
    })
  end,
}
