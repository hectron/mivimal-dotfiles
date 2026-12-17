-- Keymaps not tied to a plugin. Plugin keys live in that plugin's file.
-- See :h vim.keymap.set().

-- Escape insert mode with jj
vim.keymap.set("i", "jj", "<Esc>")

-- better up/down
vim.keymap.set({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { desc = "Down", expr = true, silent = true })
vim.keymap.set({ "n", "x" }, "<Down>", "v:count == 0 ? 'gj' : 'j'", { desc = "Down", expr = true, silent = true })
vim.keymap.set({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { desc = "Up", expr = true, silent = true })
vim.keymap.set({ "n", "x" }, "<Up>", "v:count == 0 ? 'gk' : 'k'", { desc = "Up", expr = true, silent = true })

vim.keymap.set("i", "<Tab>", function()
  if vim.fn.pumvisible() == 1 then
    return "<C-y>"
  end

  if vim.snippet.active({ direction = 1 }) then
    return "<Cmd>lua vim.snippet.jump(1)<CR>"
  end

  return "<Tab>"
end, { expr = true, desc = "Accept completion, jump to next snippet placeholder, or insert tab" })

vim.keymap.set("n", "<leader>bd", function()
  local buf = vim.api.nvim_get_current_buf()

  for _, win in ipairs(vim.fn.win_findbuf(buf)) do
    vim.api.nvim_win_call(win, function()
      local alt = vim.fn.bufnr("#")

      if alt > 0 and alt ~= buf and vim.fn.buflisted(alt) == 1 then
        vim.cmd.buffer(alt)
      else
        vim.cmd.bprevious()
      end

      if vim.api.nvim_win_get_buf(win) == buf then
        vim.cmd.enew()
      end
    end)
  end

  vim.cmd("confirm bdelete " .. buf)
end, { desc = "Delete buffer, keep window" })
