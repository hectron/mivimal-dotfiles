local M = {}

---Converts hexadecimal color codes to RGB
---
---@param hex string
---@return table
M.hex_to_rgb = function(hex)
  local _hex = hex:lower()

  return {
    tonumber(_hex:sub(2, 3), 16),
    tonumber(_hex:sub(4, 5), 16),
    tonumber(_hex:sub(6, 7), 16),
  }
end

M.wrap_in_highlight = function(text, highlight)
  return "%#" .. highlight .. "#" .. text .. "%*"
end

return M
