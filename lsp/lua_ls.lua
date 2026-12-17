-- lua-language-server, set up for Neovim config and plugin code.
-- See :h lsp-config.

local function is_neovim_lua(root)
  if not root then
    return true
  end

  local config_dir = vim.uv.fs_realpath(vim.fn.stdpath("config"))

  if root == config_dir then
    return true
  end

  return not (vim.uv.fs_stat(root .. "/.luarc.json") or vim.uv.fs_stat(root .. "/.luarc.jsonc"))
end

local function plugin_libraries()
  local libraries = { vim.env.VIMRUNTIME .. "/lua", "${3rd}/luv/library" }

  local pack_dir = vim.fn.stdpath("data") .. "/site/pack/"

  for _, dir in ipairs(vim.api.nvim_get_runtime_file("lua", true)) do
    if vim.startswith(dir, pack_dir) then
      table.insert(libraries, dir)
    end
  end

  return libraries
end

return {
  cmd = { "lua-language-server" },
  filetypes = { "lua" },
  root_markers = {
    { ".emmyrc.json", ".luarc.json", ".luarc.jsonc" },
    { ".luacheckrc", ".stylua.toml", "stylua.toml", "selene.toml", "selene.yml" },
    { ".git" },
  },
  handlers = {
    ["workspace/configuration"] = function(err, params, ctx)
      local client = vim.lsp.get_client_by_id(ctx.client_id)

      if client and client.workspace_folders and params.items[1] and not params.items[1].scopeUri then
        return {}
      end

      return vim.lsp.handlers["workspace/configuration"](err, params, ctx)
    end,
  },
  on_init = function(client)
    local root = client.workspace_folders and client.workspace_folders[1].name

    if not is_neovim_lua(root) then
      return
    end

    client.config.settings.Lua = vim.tbl_deep_extend("force", client.config.settings.Lua or {}, {
      runtime = {
        version = "LuaJIT",
        path = { "?.lua", "?/init.lua" },
        pathStrict = true,
      },
      workspace = {
        checkThirdParty = false,
        library = vim.list_extend(plugin_libraries(), { root and root .. "/lua" }),
        ignoreDir = { "/lua" },
      },
    })
  end,
  settings = {
    Lua = {
      codeLens = { enable = true },
      hint = { enable = true, semicolon = "Disable" },
    },
  },
}
