-- oil.nvim: edit directories like buffers; - opens the parent directory.
-- See :h oil.

vim.pack.add({ "https://github.com/stevearc/oil.nvim" })

require("oil").setup()

vim.keymap.set("n", "-", "<cmd>Oil<CR>", { desc = "Open parent directory" })
