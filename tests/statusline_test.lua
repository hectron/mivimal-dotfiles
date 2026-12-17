-- Statusline tests, run by `mise run test` inside the full config. They read
-- the real 'statusline' through nvim_eval_statusline(), the way Neovim draws it.
-- See :h nvim_eval_statusline().

local failures = {}

local function test(name, fn)
  local ok, err = pcall(fn)
  if not ok then
    table.insert(failures, name .. ": " .. tostring(err))
  end
end

local function statusline()
  return vim.api.nvim_eval_statusline(vim.o.statusline, {}).str
end

local function repo(name)
  local dir = vim.fn.tempname() .. "/" .. name
  vim.fn.mkdir(dir .. "/.git", "p")
  return dir
end

local function expect_project(name)
  local line = statusline()
  assert(line:find(name .. " › ", 1, true), ("expected project %q in %q"):format(name, line))
end

test("shows the project of a file in a git repo", function()
  vim.cmd.edit(repo("alpha") .. "/file.txt")
  expect_project("alpha")
end)

test("shows no project for a file outside git", function()
  local dir = vim.fn.tempname()
  vim.fn.mkdir(dir, "p")
  vim.cmd.edit(dir .. "/file.txt")
  local line = statusline()
  assert(not line:find(" › ", 1, true), ("expected no project in %q"):format(line))
end)

test("shows the new project after :saveas into another repo", function()
  vim.cmd.edit(repo("before") .. "/file.txt")
  expect_project("before")
  vim.cmd.saveas({ repo("after") .. "/file.txt", mods = { silent = true } })
  expect_project("after")
end)

if #failures > 0 then
  error(table.concat(failures, "\n"), 0)
end
