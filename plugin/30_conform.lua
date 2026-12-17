-- conform.nvim: formats on save with stylua, falling back to the LSP.
-- See :h conform.

vim.pack.add({
  "https://github.com/stevearc/conform.nvim",
})

require("conform").setup({
  formatters_by_ft = {
    lua = { "stylua" },
  },
  default_format_opts = {
    lsp_format = "fallback",
  },
  format_on_save = function(buf)
    if vim.b[buf].disable_autoformat or vim.g.disable_autoformat then
      return
    end

    return { timeout_ms = 500 }
  end,
})

vim.o.formatexpr = "v:lua.require('conform').formatexpr()"

vim.keymap.set("n", "<leader>bf", function()
  require("conform").format()
end, { desc = "Format buffer" })
