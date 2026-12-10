return {
  {
    "projekt0n/github-nvim-theme",
    lazy = false,
    config = function()
      require("plugins.theme")
    end,
  },
  {
    "lewis6991/gitsigns.nvim",
    lazy = false,
    dependencies = {
      "rafamadriz/friendly-snippets",
      "saghen/blink.lib",
      { "saghen/blink.cmp", version = "v1" },
      "Isrothy/neominimap.nvim",
      "OXY2DEV/markview.nvim",
      "lukas-reineke/indent-blankline.nvim",
      "nvim-treesitter/nvim-treesitter",
      "williamboman/mason.nvim",
      "neovim/nvim-lspconfig",
      "williamboman/mason-lspconfig.nvim",
    },
    config = function()
      require("plugins.editor")
    end,
  },
  {
    "folke/edgy.nvim",
    lazy = false,
    dependencies = {
      "nvim-tree/nvim-web-devicons",
      "nvim-tree/nvim-tree.lua",
      "rcarriga/nvim-notify",
      "ssgabrieldev/term.nvim",
      "nvim-lualine/lualine.nvim",
      "akinsho/bufferline.nvim",
      "nvim-lua/plenary.nvim",
      "olimorris/codecompanion.nvim",
      "mfussenegger/nvim-dap",
      "igorlfs/nvim-dap-view",
      "nvim-neotest/nvim-nio",
      "nvim-telescope/telescope.nvim",
      "nvim-telescope/telescope-dap.nvim",
      "nvim-telescope/telescope-ui-select.nvim",
      "nvim-telescope/telescope-live-grep-args.nvim",
    },
    config = function()
      require("plugins.panel")
    end,
  },
}
