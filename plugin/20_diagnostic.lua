-- Diagnostics: how errors and warnings from LSP servers are shown.
-- See :h vim.diagnostic.config().

vim.diagnostic.config({
  severity_sort = true,
  virtual_text = { current_line = true },
  float = { source = "if_many" },
  jump = {
    on_jump = function(diagnostic, bufnr)
      if diagnostic then
        vim.diagnostic.open_float({ bufnr = bufnr, scope = "cursor", focus = false })
      end
    end,
  },
})
