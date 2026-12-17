-- gitsigns.nvim: git change signs; also gives the statusline its branch.
-- See :h gitsigns.

vim.pack.add({ "https://github.com/lewis6991/gitsigns.nvim" })

require("gitsigns").setup()
