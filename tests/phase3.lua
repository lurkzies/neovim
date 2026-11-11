-- Needs network + tree-sitter CLI on first run (parsers are compiled locally).
local function check(ok, msg) if not ok then io.stderr:write("FAIL: " .. msg .. "\n"); vim.cmd("cquit 1") end end
local plug = require("lazy.core.config").plugins["nvim-treesitter"]
check(plug.branch == "main", "nvim-treesitter must track branch main, got " .. tostring(plug.branch))
check(plug.lazy == false, "nvim-treesitter must not be lazy-loaded")
local langs = plug.opts and plug.opts.languages
check(langs and vim.tbl_contains(langs, "typst"), "typst parser must be in opts.languages")

local ts = require("nvim-treesitter")
check(ts.install, "main-branch API (install) missing - still on master?")
ts.install(langs):wait(600000)
-- config() already started an async install; wait until every parser is actually on disk.
local function all_installed()
  local have = ts.get_installed("parsers")
  return vim.iter(langs):all(function(l) return vim.tbl_contains(have, l) end)
end
check(vim.wait(600000, all_installed, 500), "parsers not all installed: " .. vim.inspect(ts.get_installed("parsers")))

local function active_after_edit(path)
  vim.cmd("edit! " .. path)
  vim.wait(2000, function() return vim.treesitter.highlighter.active[vim.api.nvim_get_current_buf()] ~= nil end, 50)
  return vim.treesitter.highlighter.active[vim.api.nvim_get_current_buf()] ~= nil
end
local dir = vim.fn.tempname(); vim.fn.mkdir(dir)
vim.fn.writefile({ "local x = 1" }, dir .. "/a.lua")
vim.fn.writefile({ "= Title", "#let x = 1" }, dir .. "/a.typ")
check(vim.filetype.match({ filename = "a.typ" }) == "typst", ".typ must detect as typst natively")
check(active_after_edit(dir .. "/a.lua"), "treesitter highlight not started for lua")
check(active_after_edit(dir .. "/a.typ"), "treesitter highlight not started for typst")
print("phase3 OK")
