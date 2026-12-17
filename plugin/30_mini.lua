-- Small mini.nvim modules: text objects, icons, autopairs, surround (gs*).
-- See :h mini.ai, :h mini.icons, :h mini.pairs, and :h mini.surround.

local mini = function(plugin)
  return "https://github.com/nvim-mini/" .. plugin
end

vim.pack.add({
  mini("mini.ai"),
  mini("mini.icons"),
  mini("mini.pairs"),
  mini("mini.surround"),
})

require("mini.ai").setup({
  mappings = {
    around_next = "aN",
    inside_next = "iN",
    around_last = "aL",
    inside_last = "iL",
    goto_left = "",
    goto_right = "",
  },
})
require("mini.icons").setup()
require("mini.pairs").setup()
require("mini.surround").setup({
  mappings = {
    add = "gsa",
    delete = "gsd",
    find = "gsf",
    find_left = "gsF",
    highlight = "gsh",
    replace = "gsr",
  },
})
