-- rose-pine colorscheme with a transparent background.
-- See :h :colorscheme.

vim.pack.add({
  {
    src = "https://github.com/rose-pine/neovim",
    name = "rose-pine",
  },
})

require("rose-pine").setup({
  styles = {
    transparency = true,
  },
})

vim.cmd.colorscheme([[rose-pine]])
