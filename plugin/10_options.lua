-- Options: stock behavior, set first so <Leader> exists before any mapping.
-- See :h option-list and :h mapleader.

vim.g.mapleader = " " --- <space> is leader

vim.opt.cursorline = true
vim.opt.complete = { ".^5", "o^5" }
vim.opt.completeopt = { "fuzzy", "menuone", "noselect", "popup" }
vim.opt.autocomplete = true
vim.opt.pumborder = "rounded"
vim.opt.pumheight = 7
vim.opt.winborder = "rounded"
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.grepprg = "rg --vimgrep --smart-case"
vim.opt.switchbuf = "useopen,uselast"
vim.opt.termguicolors = true
vim.opt.laststatus = 3
vim.opt.updatetime = 250
vim.opt.showtabline = 1

local paste = function()
  return {
    vim.fn.split(vim.fn.getreg(""), "\n"),
    vim.fn.getregtype(""),
  }
end

vim.o.clipboard = "unnamedplus"
vim.g.clipboard = {
  name = "OSC 52",
  copy = {
    ["+"] = require("vim.ui.clipboard.osc52").copy("+"),
    ["*"] = require("vim.ui.clipboard.osc52").copy("*"),
  },
  paste = {
    ["+"] = paste,
    ["*"] = paste,
  },
} --- Better sequence to integrate clipboard with tmux

--- Disable providers that I'm not using
vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_python3_provider = 0
vim.g.loaded_ruby_provider = 0
