-- Lua buffers: fold with treesitter.
-- See :h ftplugin.

local window = vim.wo[0][0]
window.foldmethod = "expr"
window.foldexpr = vim.treesitter.foldexpr
window.foldlevel = 99

vim.b.undo_ftplugin = (vim.b.undo_ftplugin or "") .. "\n setlocal foldmethod< foldlevel<"
