local vim = vim

vim.g.mapleader = ";"
-- vim.g.border_style = { "🭽", "▔", "🭾", "▕", "🭿", "▁", "🭼", "▏" }
vim.g.border_style = { "┌", "─", "┐", "│", "┘", "─", "└", "│" }
-- vim.g.border_style = { "╭", "─", "╮", "│", "╯", "─", "╰", "│" }

if vim.fn.executable("/usr/bin/fish") == 1 then
  vim.o.shell = "/usr/bin/fish"
end

if vim.env.SSH_TTY then
  local function paste()
    return { vim.fn.split(vim.fn.getreg(""), "\n"), vim.fn.getregtype("") }
  end
  local osc52 = require("vim.ui.clipboard.osc52")
  vim.g.clipboard = {
    name = "OSC 52",
    copy = {
      ["+"] = osc52.copy("+"),
      ["*"] = osc52.copy("*"),
    },
    paste = {
      ["+"] = paste,
      ["*"] = paste,
    },
  }
end

vim.wo.wrap = false
vim.wo.number = true
vim.wo.relativenumber = true

local tab_len = 2
vim.opt.splitkeep = "screen"
vim.opt.termguicolors = true
vim.opt.mouse = "a"
vim.opt.background = "dark"
vim.opt.cmdheight = 0
-- vim.opt.messagesopt = "wait:0,history:500,progress:c"
vim.opt.cursorline = true
vim.opt.tabstop = tab_len
vim.opt.softtabstop = tab_len
vim.opt.shiftwidth = tab_len
vim.opt.expandtab = true
vim.opt.swapfile = true
vim.opt.directory = "/tmp//"
vim.opt.splitright = true
vim.opt.smartindent = true
vim.opt.scrolloff = 5
vim.opt.sidescrolloff = 25
vim.opt.termsync = false
vim.opt.timeout = false
vim.opt.undodir = vim.fn.stdpath("data") .. "/undo"
vim.opt.undofile = true
vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.lsp.foldexpr()"
vim.opt.foldlevel = 99

vim.o.confirm = true

require("keymaps")

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
  local output = vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "--branch=stable",
    "https://github.com/folke/lazy.nvim.git",
    lazypath,
  })

  if vim.v.shell_error ~= 0 then
    error("Failed to install lazy.nvim:\n" .. output)
  end
end

vim.opt.rtp:prepend(lazypath)
require("lazy").setup({
  { import = "plugins" },
})
