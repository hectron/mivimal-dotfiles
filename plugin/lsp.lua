vim.lsp.config("*", {
  capabilities = {
    textDocument = {
      semanticTokens = {
        multilineTokenSupport = true,
      },
    },
  },
})

vim.lsp.enable({
  "lua_ls",
  "terraformls",
})

local augroup = vim.api.nvim_create_augroup("personal.lsp", { clear = true })

vim.api.nvim_create_autocmd("LspAttach", {
  group = augroup,
  ---@param args vim.event.lspattach.data
  callback = function(args)
    local buf = args.buf
    local client = vim.lsp.get_client_by_id(args.data.client_id)

    if not client then
      return
    end

    local autotrigger = false

    if client.name == "obsidian-ls" then
      vim.bo[buf].completeopt = "menuone,noselect,fuzzy,nosort"
      autotrigger = true
    end

    vim.lsp.completion.enable(true, client.id, buf, { autotrigger = autotrigger })
  end,
})

--- Inline lsp progress
vim.api.nvim_create_autocmd("LspProgress", {
  group = augroup,
  callback = function(ev)
    local value = ev.data.params.value
    if value.kind == "begin" and not value.message then
      return
    end

    vim.api.nvim_echo({ { value.message or "done" } }, false, {
      id = "lsp." .. ev.data.client_id,
      kind = "progress",
      source = "vim.lsp",
      title = value.title,
      status = value.kind ~= "end" and "running" or "success",
      percent = value.percentage,
    })
  end,
})

--- Helper function to show LSP status
vim.api.nvim_create_user_command("LspInfo", function()
  vim.cmd("checkhealth vim.lsp")
end, { desc = "Show LSP information" })
