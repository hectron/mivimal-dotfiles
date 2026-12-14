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
  local libraries = { vim.env.VIMRUNTIME, "${3rd}/luv/library" }

  local pack_dir = vim.fn.stdpath("data") .. "/site/pack/"

  for _, dir in ipairs(vim.api.nvim_get_runtime_file("lua", true)) do
    if vim.startswith(dir, pack_dir) and not dir:find("/nvim-lspconfig/", 1, true) then
      table.insert(libraries, dir)
    end
  end

  return libraries
end

return {
  on_init = function(client)
    local root = client.workspace_folders and client.workspace_folders[1].name

    if not is_neovim_lua(root) then
      return
    end

    client.config.settings.Lua = vim.tbl_deep_extend("force", client.config.settings.Lua or {}, {
      runtime = {
        version = "LuaJIT",
        path = { "lua/?.lua", "lua/?/init.lua" },
      },
      workspace = {
        checkThirdParty = false,
        library = plugin_libraries(),
      },
    })
  end,
  settings = {
    Lua = {},
  },
}
