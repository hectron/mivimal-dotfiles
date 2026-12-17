-- Statusline: draws lua/mivimal/statusline.lua, then Neovim's stock statusline.
-- See :h 'statusline'.

local statusline = require("mivimal.statusline")

statusline.set_highlights()

local group = vim.api.nvim_create_augroup("personal.statusline", { clear = true })

vim.api.nvim_create_autocmd("ColorScheme", {
  desc = "Re-link statusline mode highlights after a colorscheme clears them",
  group = group,
  callback = statusline.set_highlights,
})

vim.api.nvim_create_autocmd("ModeChanged", {
  desc = "Redraw the statusline so the mode label follows the current mode",
  group = group,
  command = "redrawstatus",
})

local stock = vim.api.nvim_get_option_info2("statusline", {}).default

vim.opt.statusline = "%{%v:lua.require'mivimal.statusline'.render()%}" .. stock
