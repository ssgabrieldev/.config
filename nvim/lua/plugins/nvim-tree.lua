return {
  "nvim-tree/nvim-tree.lua",
  lazy = false,
  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },
  config = function()
    require("nvim-tree").setup({
      renderer = {
        indent_markers = {
          enable = true,
          inline_arrows = true,
          icons = { corner = "▏", edge = "▏", item = "▏", bottom = " ", none = " " },
        },
      },
      filters = { enable = false },
      actions = {
        open_file = {
          resize_window = false,
          window_picker = { enable = false }
        }
      },
      update_focused_file = { enable = true }
    })

    vim.keymap.set("n", "<leader>ee", function()
      require("nvim-tree.api").tree.toggle()
    end, { desc = "Toggle NvimTree", silent = true })
  end,
}
