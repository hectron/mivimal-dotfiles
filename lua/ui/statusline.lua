local M = {}

local modes = {
  n = { "NORMAL", "StlModeNormal" },
  i = { "INSERT", "StlModeInsert" },
  v = { "VISUAL", "StlModeVisual" },
  V = { "V-LINE", "StlModeVisual" },
  ["\22"] = { "V-BLOCK", "StlModeVisual" },
  s = { "SELECT", "StlModeVisual" },
  S = { "S-LINE", "StlModeVisual" },
  ["\19"] = { "S-BLOCK", "StlModeVisual" },
  c = { "COMMAND", "StlModeCommand" },
  R = { "REPLACE", "StlModeReplace" },
  t = { "TERMINAL", "StlModeTerminal" },
}

local mode_links = {
  StlModeNormal = "Directory",
  StlModeInsert = "String",
  StlModeVisual = "Statement",
  StlModeCommand = "Constant",
  StlModeReplace = "DiagnosticError",
  StlModeTerminal = "DiagnosticHint",
}

local function set_highlights()
  for group, target in pairs(mode_links) do
    vim.api.nvim_set_hl(0, group, { link = target, default = true })
  end
end

local function hl(text, group)
  return color_utils.wrap_in_highlight(text, group)
end

local function escape(str)
  return (str:gsub("%%", "%%%%"))
end

local function render_mode()
  local mode = vim.api.nvim_get_mode().mode
  local label, group = unpack(modes[mode:sub(1, 1)] or { mode:upper(), "StlModeNormal" })

  return hl(" " .. label .. " ", group)
end

local function render_git()
  local head = vim.b.gitsigns_head

  if not head or head == "" then
    return ""
  end

  local status = vim.b.gitsigns_status
  local text = tools.ui.icons.branch .. escape(head)

  if status and status ~= "" then
    text = text .. " " .. escape(status)
  end

  return hl(text, "DiagnosticOk") .. " "
end

local function render_project()
  if vim.bo.buftype ~= "" then
    return ""
  end

  local root = tools.get_path_root(vim.api.nvim_buf_get_name(0))

  if not root then
    return ""
  end

  local icon = MiniIcons.get("directory", root)

  return icon .. " " .. escape(vim.fs.basename(root)) .. " › "
end

local function render_file_icon()
  local name = vim.api.nvim_buf_get_name(0)

  if name == "" then
    return ""
  end

  local icon, group = MiniIcons.get("file", name)

  return hl(icon, group) .. " "
end

M.render = function()
  return table.concat({
    render_mode(),
    " ",
    render_git(),
    render_project(),
    render_file_icon(),
  })
end

set_highlights()

local group = vim.api.nvim_create_augroup("personal.statusline", { clear = true })

vim.api.nvim_create_autocmd("ColorScheme", {
  desc = "Re-link statusline mode highlights after a colorscheme clears them",
  group = group,
  callback = set_highlights,
})

vim.api.nvim_create_autocmd("ModeChanged", {
  desc = "Redraw the statusline so the mode label follows the current mode",
  group = group,
  command = "redrawstatus",
})

local stock = vim.api.nvim_get_option_info2("statusline", {}).default

vim.opt.statusline = "%{%v:lua.require('ui.statusline').render()%}" .. stock

return M
