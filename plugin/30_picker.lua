-- fzf-lua: fuzzy finding for files, grep, buffers, help, and diagnostics.
-- See :h fzf-lua-buffers-and-files.

vim.pack.add({ "https://github.com/ibhagwan/fzf-lua" })

require("fzf-lua").setup()
require("fzf-lua").register_ui_select()

vim.keymap.set("n", "<Leader><Leader>", function()
  require("fzf-lua").files()
end, { desc = "Find files" })

vim.keymap.set("n", "<leader>bb", function()
  require("fzf-lua").buffers()
end, { desc = "Pick buffer" })

vim.keymap.set("n", "<leader>fg", function()
  require("fzf-lua").live_grep_native()
end, { desc = "Live grep" })

vim.keymap.set("n", "<leader>fh", function()
  require("fzf-lua").helptags()
end, { desc = "Help tags" })

vim.keymap.set("n", "<leader>fw", function()
  require("fzf-lua").grep_cword()
end, { desc = "Grep word under cursor" })

vim.keymap.set("n", "<leader>fr", function()
  require("fzf-lua").resume()
end, { desc = "Resume last picker" })

vim.keymap.set("n", "<leader>fd", function()
  require("fzf-lua").diagnostics_document()
end, { desc = "Buffer diagnostics" })

vim.keymap.set("n", "<leader>fD", function()
  require("fzf-lua").diagnostics_workspace()
end, { desc = "Workspace diagnostics" })
