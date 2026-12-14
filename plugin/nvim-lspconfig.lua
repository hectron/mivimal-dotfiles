vim.pack.add({ "https://github.com/neovim/nvim-lspconfig" })

vim.lsp.config("*", {
  capabilities = {
    textDocument = {
      semanticTokens = {
        multilineTokenSupport = true,
      },
    },
  },
  root_markers = { ".git" },
})

vim.lsp.enable({
  "lua_ls",
  "terraformls",
})
-- NOTE: you don't need this is you are on neovim 0.13 (nightly)
-- HACK: to trigger on every ASCII char
local chars = {}
for i = 32, 126 do
  table.insert(chars, string.char(i))
end

--- I experienced some LSP clients freezing up, causing Neovim to hang
--- We have to temporarily disable semantic tokens provider to remediate
--- @see https://github.com/neovim/neovim/issues/36257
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

    --- hack for the terraform provider hanging
    if client.server_capabilities then
      client.server_capabilities.semanticTokensProvider = nil
    end

    if client.name == "obsidian-ls" and client.server_capabilities.completionProvider then
      client.server_capabilities.completionProvider.triggerCharacters = chars
      vim.bo[buf].completeopt = "menuone,noselect,fuzzy,nosort"
    end

    vim.lsp.completion.enable(true, client.id, buf, { autotrigger = true })

    vim.keymap.set("n", "<leader>F", vim.lsp.buf.format, { desc = "[F]ormat", buf = buf })
  end,
})

--- Inline lsp progress
vim.api.nvim_create_autocmd("LspProgress", {
  group = augroup,
  callback = function(ev)
    local value = ev.data.params.value

    vim.api.nvim_echo({ { value.message or "done" } }, false, {
      id = "lsp." .. ev.data.params.token,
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
