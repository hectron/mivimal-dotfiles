-- nvim-treesitter: installs parsers; highlighting starts per filetype.
-- See :h nvim-treesitter-intro and :h vim.treesitter.start().

vim.pack.add({ "https://github.com/nvim-treesitter/nvim-treesitter" })

vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(event)
    local name, kind = event.data.spec.name, event.data.kind

    if name == "nvim-treesitter" and kind == "update" then
      if not event.data.active then
        vim.cmd.packadd("nvim-treesitter")
      end

      vim.cmd("TSUpdate")
    end
  end,
})

local treesitter = require("nvim-treesitter")
local ensure_installed = {
  "bash",
  "diff",
  "dockerfile",
  "editorconfig",
  "git_config",
  "git_rebase",
  "gitcommit",
  "gitignore",
  "hcl",
  "json",
  "lua",
  "markdown",
  "markdown_inline",
  "python",
  "ruby",
  "rust",
  "toml",
  "vim",
  "vimdoc",
  "yaml",
}

treesitter.setup({})
treesitter.install(ensure_installed)

vim.api.nvim_create_autocmd("FileType", {
  desc = "Start treesitter highlighting when a parser exists for the filetype",
  group = vim.api.nvim_create_augroup("personal.treesitter", { clear = true }),
  callback = function(event)
    local lang = vim.treesitter.language.get_lang(event.match)

    if lang and vim.treesitter.language.add(lang) then
      vim.treesitter.start(event.buf, lang)
    end
  end,
})
