return {
  "folke/edgy.nvim",
  lazy = false,
  config = function()
    local edgy_state = {
      resizing_step = 2,
      left = {
        size = math.floor(vim.o.columns * 0.25)
      },
      right = {
        size = math.floor(vim.o.columns * 0.25)
      },
      bottom = {
        size = math.floor(vim.o.lines * 0.4)
      }
    }
    local wo = {
      winfixbuf = true,
      winbar = false,
      sidescrolloff = 0
    }

    local filter = function(_, win)
      return vim.api.nvim_win_get_config(win).relative == ""
    end

    local edgy_resize_vertical = function(win, step)
      if (step < 0 and win.height > 0) or (step > 0 and win.height < vim.o.lines) then
        edgy_state[win.view.edgebar.pos].size = win.height + step
        win:resize("height", step)
      end
    end

    local edgy_resize_horizontal = function(win, step)
      if (step < 0 and win.width > 0) or (step > 0 and win.width < vim.o.columns) then
        edgy_state[win.view.edgebar.pos].size = win.width + step
        win:resize("width", step)
      end
    end

    require("edgy").setup({
      animate = {
        enabled = false,
      },
      left = {
        { ft = "NvimTree", wo = wo }
      },
      bottom = {
        { ft = "term-nvim",       wo = wo, filter = filter },
        { ft = "dap-view://main", wo = wo, },
        { ft = "dap-view-term",   wo = wo, },
        { ft = "dap-view",        wo = wo, },
        { ft = "dap-repl",        wo = wo, },
        { ft = "qf",              wo = wo, },
        { ft = "help",            wo = wo, },
      },
      right = {
        { ft = "codecompanion",            wo = wo, filter = filter },
        { ft = "codecompanion_chat_input", wo = wo, size = { height = 8 }, filter = filter },
      },
      options = {
        left = {
          size = function()
            return edgy_state.left.size
          end
        },
        bottom = {
          size = function()
            return edgy_state.bottom.size
          end
        },
        right = {
          size = function()
            return edgy_state.right.size
          end
        },
        top = { size = 0 },
      },
      keys = {
        ["<a-l>"] = function(win)
          edgy_resize_horizontal(win, edgy_state.resizing_step)
        end,
        ["<a-h>"] = function(win)
          edgy_resize_horizontal(win, -edgy_state.resizing_step)
        end,
        ["<a-k>"] = function(win)
          edgy_resize_vertical(win, edgy_state.resizing_step)
        end,
        ["<a-j>"] = function(win)
          edgy_resize_vertical(win, -edgy_state.resizing_step)
        end,
      }
    })
  end,
}
