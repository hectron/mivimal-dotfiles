-- obsidian.nvim, loaded on first use: <Leader>o, :Obsidian, or a vault note.
-- See :h obsidian.

vim.pack.add({ "https://github.com/obsidian-nvim/obsidian.nvim" }, { load = false })

local workspaces = vim
  .iter({
    {
      name = "personal",
      path = "~/me/notes",
    },
    {
      name = "work",
      path = os.getenv("WORK_NOTES_DIR"),
    },
  })
  :filter(function(workspace)
    local path = workspace.path

    if not path or path == "" then
      return false
    end

    return vim.fn.isdirectory(vim.fs.abspath(workspace.path)) == 1
  end)
  :totable()

local loaded = false

local function load()
  if loaded then
    return
  end

  loaded = true
  vim.cmd.packadd("obsidian.nvim")

  require("obsidian").setup({
    legacy_commands = false,
    picker = {
      name = "fzf-lua",
    },
    daily_notes = {
      folder = "diary/" .. os.date("%Y"),
      schedule = "calendar",
    },
    workspaces = workspaces,
  })
end

vim.api.nvim_create_user_command("Obsidian", function(opts)
  load()
  vim.cmd("Obsidian " .. opts.args)
end, { nargs = "*", desc = "Load obsidian.nvim and run an Obsidian command" })

local vault_patterns = vim.tbl_map(function(workspace)
  return vim.fs.abspath(workspace.path) .. "/*.md"
end, workspaces)

if #vault_patterns > 0 then
  vim.api.nvim_create_autocmd({ "BufReadPre", "BufNewFile" }, {
    desc = "Load obsidian.nvim for markdown files inside a vault",
    group = vim.api.nvim_create_augroup("personal.obsidian", { clear = true }),
    pattern = vault_patterns,
    once = true,
    callback = function(ev)
      load()

      if ev.event == "BufNewFile" then
        vim.schedule(function()
          vim.api.nvim_exec_autocmds("FileType", { group = "obsidian_setup", buffer = ev.buf, modeline = false })
          vim.api.nvim_exec_autocmds("BufEnter", { group = "obsidian_setup", buffer = ev.buf, modeline = false })
        end)
      end
    end,
  })
end

local function obsidian(subcommand)
  return function()
    load()
    vim.cmd("Obsidian " .. subcommand)
  end
end

vim.keymap.set("n", "<leader>od", obsidian("today"), { desc = "[o]bsidian [d]iary (today)" })
vim.keymap.set("n", "<leader>os", obsidian("search"), { desc = "[o]bsidian [s]earch" })
vim.keymap.set("n", "<leader>oq", obsidian("quick_switch"), { desc = "[o]bsidian [q]uick switch" })
vim.keymap.set("n", "<leader>on", obsidian("new"), { desc = "[o]bsidian [n]ote" })
vim.keymap.set("n", "<leader>ot", obsidian("tags"), { desc = "[o]bsidian [t]ags" })
vim.keymap.set("n", "<leader>oc", obsidian("toc"), { desc = "[o]bsidian table of [c]ontents" })
