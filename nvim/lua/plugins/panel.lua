local vim = vim
local border_style = vim.g.border_style

-- **************** LAYOUT **************** --

local edgy_state = {
  resizing_step = 2,
  left = {
    size = math.floor(vim.o.columns * 0.3)
  },
  right = {
    size = math.floor(vim.o.columns * 0.3)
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

vim.pack.add({
  "https://github.com/folke/edgy.nvim",
}, { confirm = vim.g.vim_pack_add_confirm })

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

-- ***************** FILE TREE *************** --
vim.pack.add({
  "https://github.com/nvim-tree/nvim-web-devicons",
  "https://github.com/nvim-tree/nvim-tree.lua"
}, { confirm = vim.g.vim_pack_add_confirm })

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

-- ************** NOTIFICATION **************** --
vim.pack.add({
  "https://github.com/rcarriga/nvim-notify",
}, { confirm = vim.g.vim_pack_add_confirm })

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

-- ************** TERMINAL *************** --
local lazygit = { term = nil, win = nil }

vim.pack.add({
  "https://github.com/ssgabrieldev/term.nvim",
}, { confirm = vim.g.vim_pack_add_force })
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

-- ************** STATUS LINE ************** --
vim.pack.add({
  "https://github.com/nvim-lualine/lualine.nvim",
}, { confirm = vim.g.pack_add_confirm })

local lualine_companion = require("lualine.component"):extend()
lualine_companion.processing = false
lualine_companion.spinner_index = 1
lualine_companion.spinner_symbols = {
  "·",
  "•",
  "●",
}

function lualine_companion:init(options)
  lualine_companion.super.init(self, options)

  local group = vim.api.nvim_create_augroup("CodeCompanionHooks", {})

  vim.api.nvim_create_autocmd({ "User" }, {
    pattern = "CodeCompanionRequest*",
    group = group,
    callback = function(request)
      if request.match == "CodeCompanionRequestStarted" then
        self.processing = true
      elseif request.match == "CodeCompanionRequestFinished" then
        self.processing = false
      end
    end,
  })
end

function lualine_companion:update_status()
  local label = "AI"

  if self.processing then
    self.spinner_index = (self.spinner_index % #lualine_companion.spinner_symbols) + 1
    label = label .. " " .. lualine_companion.spinner_symbols[self.spinner_index]
  end

  return label
end

lualine_companion:init()

require("lualine").setup({
  options = {
    globalstatus = true,
    component_separators = { left = "", right = "" },
    section_separators = { left = "", right = "" },
    refresh = {
      refresh_time = 120,
      statusline = 120
    }
  },
  sections = {
    lualine_x = {
      'encoding',
      'fileformat',
      'filetype',
      function() return lualine_companion:update_status() end
    }
  }
})

vim.pack.add({
  "https://github.com/akinsho/bufferline.nvim"
}, { confirm = vim.g.vim_pack_add_confirm })

require("bufferline").setup({
  options = {
    mode = "buffers",
    separator_style = { "", "" },
    indicator = { icon = "▎", style = "none" },
    diagnostics = "nvim_lsp",
    diagnostics_indicator = true,
    color_icons = true,
    offsets = {
      { filetype = "NvimTree",      text = "NvimTree", text_align = "center", separator = true, highlight = "NvimTreeNormal" },
      { filetype = "codecompanion", text = "",         text_align = "center", separator = true, highlight = "NvimTreeNormal" },
    },
  },
})

vim.keymap.set("n", "<TAB>", "<Cmd>BufferLineCycleNext<CR>", { desc = "Next Buffer", noremap = true, silent = true })
vim.keymap.set("n", "<S-TAB>", "<Cmd>BufferLineCyclePrev<CR>",
  { desc = "Previous Buffer", noremap = true, silent = true })
vim.keymap.set("n", "<leader>bh", "<Cmd>BufferLineMovePrev<CR>",
  { desc = "Move Buffer Left", noremap = true, silent = true })
vim.keymap.set("n", "<leader>bl", "<Cmd>BufferLineMoveNext<CR>",
  { desc = "Move Buffer Right", noremap = true, silent = true })
vim.keymap.set("n", "<leader>bp", "<Cmd>BufferLinePick<CR>", { desc = "Buffer picker", noremap = true, silent = true })
vim.keymap.set("n", "<leader>bc", "<Cmd>BufferLinePickClose<CR>",
  { desc = "Close buffer via picker", noremap = true, silent = true })
vim.keymap.set("n", "<leader>bH", "<Cmd>BufferLineCloseLeft<CR>",
  { desc = "Close all buffers to the left", noremap = true, silent = true })
vim.keymap.set("n", "<leader>bL", "<Cmd>BufferLineCloseRight<CR>",
  { desc = "Close all buffers to the right", noremap = true, silent = true })
vim.keymap.set("n", "<leader>bO", "<Cmd>BufferLineCloseOthers<CR>",
  { desc = "Close all other buffers", noremap = true, silent = true })

-- **************** AI **************** --
vim.pack.add({
  "https://github.com/nvim-lua/plenary.nvim",
  "https://github.com/olimorris/codecompanion.nvim",
  "https://github.com/rcarriga/nvim-notify",
}, { confirm = vim.g.vim_pack_add_confirm })

local copilot_model = {
  name = "copilot",
  model = "gpt-4.1"
}
require("codecompanion").setup({
  display = {
    chat = {
      input = {
        layout = "split"
      }
    }
  },
  interactions = {
    chat = {
      adapter = copilot_model
    },
    inline = {
      adapter = copilot_model,
    },
    cmd = {
      adapter = copilot_model,
    }
  }
})

vim.keymap.set("n", "<leader>cc", "<cmd>CodeCompanionChat Toggle<cr>", {
  desc = "Code Companion Toggle Chat",
  silent = true
})

-- **************** DEBUGGER ************* --
vim.pack.add({
  "https://github.com/mfussenegger/nvim-dap",
  "https://github.com/igorlfs/nvim-dap-view",
  "https://github.com/nvim-neotest/nvim-nio",
  "https://github.com/nvim-telescope/telescope.nvim",
  "https://github.com/nvim-telescope/telescope-dap.nvim",
  "https://github.com/rcarriga/nvim-notify",
  "https://github.com/nvim-tree/nvim-tree.lua",
}, { confirm = vim.g.vim_pack_add_confirm })

local js_debugger = { "pwa-chrome", "pwa-node" }
local build_title = function(title, icon)
  return function(width)
    if width <= 118 then
      return icon
    end

    return title
  end
end

vim.fn.sign_define("DapBreakpoint", { text = "", texthl = "", linehl = "", numhl = "" })
vim.fn.sign_define("DapBreakpointRejected", { text = "", texthl = "", linehl = "", numhl = "" })

for _, debugger in ipairs(js_debugger) do
  require("dap").adapters[debugger] = function(cb, config)
    if config.preLaunchTask then
      vim.fn.system(config.preLaunchTask)
    end

    local adap = {
      type = "server",
      host = "localhost",
      port = "${port}",
      protocol = "inspector",
      executable = {
        command = "js-debug-adapter",
        args = { "${port}" },
      }
    }

    cb(adap)
  end
end

require("dap").adapters.firefox = function(cb, config)
  if config.preLaunchTask then
    vim.fn.system(config.preLaunchTask)
  end

  cb({
    type = "executable",
    command = "firefox-debug-adapter",
  })
end

require("dap").listeners.before.attach.dapui_config = function()
  vim.notify("Debugger attatched", "info")
end
require("dap").listeners.before.launch.dapui_config = function()
  vim.notify("Debugger launched", "info")
end
require("dap").listeners.before.event_exited.dapui_config = function()
  vim.notify("Debugger exited", "info")
end

require("dap-view").setup({
  winbar = {
    default_section = "watches",
    sections = { "watches", "scopes", "exceptions", "breakpoints", "threads", "repl", "console" },
    controls = { enabled = true },
    base_sections = {
      breakpoints = { label = build_title("Breakpoints", ""), keymap = "B" },
      scopes = { label = build_title("Scopes", "󰭳"), keymap = "S" },
      exceptions = { label = build_title("Exceptions", "󱈸"), keymap = "E" },
      watches = { label = build_title("Watches", "󰈈"), keymap = "W" },
      threads = { label = build_title("Threads", ""), keymap = "T" },
      repl = { label = build_title("REPL", ""), keymap = "R" },
      sessions = { label = build_title("Sessions", "󰭳"), keymap = "K" },
      console = { label = build_title("Console", ""), keymap = "C" },
    },
  }
})

vim.keymap.set("n", "<leader>db", function()
  require("dap").toggle_breakpoint()
end, { desc = "Debugger toggle breakpoint" })
vim.keymap.set("n", "<leader>de", function()
  require("dap").terminate({
    on_done = function()
      vim.notify("Debugger terminated", "info")
    end
  })
end, { desc = "Debugger terminate" })
vim.keymap.set("n", "<leader>dr", function()
  require("dap").continue()
end, { desc = "Debugger continue" })
vim.keymap.set({ "n", "v" }, "<leader>dh", function()
  require("dap.ui.widgets").hover(nil, { border = vim.g.border_style })
end, { desc = "Debugger add expression" })
vim.keymap.set("n", "<leader>du", function()
  require("dap").toggle_breakpoint()
end, { desc = "DAP: Toggle Breakpoint" })
vim.keymap.set("n", "<leader>db", function()
  require("dap").toggle_breakpoint()
end, { desc = "DAP: Toggle Breakpoint" })
vim.keymap.set("n", "<leader>de", function()
  require("dap").terminate({
    on_done = function()
      vim.notify("Debugger terminated", "info")
    end,
  })
end, { desc = "DAP: Terminate" })
vim.keymap.set("n", "<leader>dr", function()
  require("dap").continue()
end, { desc = "DAP: Continue/Start" })
vim.keymap.set({ "n", "v" }, "<leader>dh", function()
  require("dap.ui.widgets").hover(nil, { border = vim.g.border_style or "rounded" })
end, { desc = "DAP: Hover Expression" })
vim.keymap.set({ "n" }, "<leader>du", function()
  require("dap-view").toggle()
end, { desc = "Debugger toggle ui" })
vim.keymap.set({ "n", "v" }, "<leader>dw", function()
  require("dap-view").add_expr()
end, { desc = "Debugger add expression" })

-- ************ Finder ***************** --
vim.pack.add({
  "https://github.com/nvim-telescope/telescope.nvim",
  "https://github.com/nvim-lua/plenary.nvim",
  "https://github.com/nvim-telescope/telescope-dap.nvim",
  "https://github.com/nvim-telescope/telescope-ui-select.nvim",
  "https://github.com/nvim-telescope/telescope-live-grep-args.nvim",
}, { confirm = vim.g.vim_pack_add_confirm })

require("telescope").load_extension("ui-select")
require("telescope").load_extension("live_grep_args")
require("telescope").setup({
  extensions = {
    ["ui-select"] = { require("telescope.themes").get_dropdown({}) }
  },
  defaults = {
    preview = true,
    dynamic_preview_title = true,
    layout_strategy = "vertical",
    layout_config = {
      vertical = {
        preview_cutoff = 0
      }
    },
    sorting_strategy = "descending",
    borderchars = { border_style[2], border_style[4], border_style[6], border_style[8], border_style[1], border_style[3], border_style[5], border_style[7] },
    file_ignore_patterns = { "node_modules", ".git/" },
    mappings = {
      n = {
        ["<leader><leader>"] = require("telescope.actions").close
      }
    }
  },
  pickers = {
    buffers = {
      mappings = {
        i = {
          ["<leader>x"] = require("telescope.actions").delete_buffer
        }
      }
    }
  }
})

vim.keymap.set({ "n", "t" }, "<leader>ff", function()
  require("telescope.builtin").find_files({ hidden = true, no_ignore = true })
end, { desc = "Find file" })
vim.keymap.set({ "n", "t" }, "<leader>fgs", function()
  require("telescope.builtin").git_status()
end, { desc = "Git status" })
vim.keymap.set({ "n", "t" }, "<leader>fgb", function()
  require("telescope.builtin").git_branches()
end, { desc = "Git status" })
vim.keymap.set({ "n", "t" }, "<leader>fw", function()
  require("telescope").extensions.live_grep_args.live_grep_args()
end, { desc = "Find pattern with args" })
vim.keymap.set({ "n", "t" }, "<leader>fb", function()
  require("telescope.builtin").buffers()
end, { desc = "Find buffer" })
vim.keymap.set({ "n", "t" }, "<leader>fr", function()
  require("telescope.builtin").resume()
end, { desc = "Resume last picker" })
vim.keymap.set({ "n", "t" }, "<leader>fc", function()
  require("telescope.builtin").find_files({ hidden = true, no_ignore = true, cwd = "~/.config/nvim" })
end, { desc = "Find config files", silent = true })
vim.keymap.set({ "n", "t" }, "<leader>fn", function()
  vim.cmd("Telescope notify")
end, { desc = "Find notification", silent = true })
