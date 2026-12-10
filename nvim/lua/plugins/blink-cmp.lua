return {
  "saghen/blink.cmp",
  version = "v1",
  lazy = false,
  dependencies = {
    "rafamadriz/friendly-snippets",
    "saghen/blink.lib",
  },
  config = function()
    require("blink.cmp").setup({
      fuzzy = { implementation = "lua" },
      cmdline = {
        enabled = true,
        keymap = { preset = "cmdline" },
        sources = { "buffer", "cmdline" },
        completion = {
          menu = { auto_show = true },
          list = {
            selection = {
              preselect = false,
              auto_insert = true
            }
          },
        }
      },
      completion = {
        menu = {
          border = vim.g.border_style
        },
        documentation = {
          auto_show = true,
          window = {
            border = vim.g.border_style
          }
        },
        ghost_text = { enabled = true },
        list = {
          selection = {
            preselect = false,
            auto_insert = true
          }
        },
      },
      sources = {
        default = { "lsp", "path", "snippets", "buffer" },
        providers = {
          codecompanion = {
            name = "CodeCompanion",
            module = "codecompanion.providers.completion.blink",
            opts = {}
          },
        },
      },
      keymap = {
        ["<s-tab>"] = { "select_prev", "fallback" },
        ["<tab>"] = { "select_next", "fallback" },
        ["<cr>"] = { "accept", "fallback" },
        ["<c-u>"] = { "scroll_documentation_up", "fallback" },
        ["<c-d>"] = { "scroll_documentation_down", "fallback" }
      }
    })
  end,
}
