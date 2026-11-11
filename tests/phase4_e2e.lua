-- Needs network on first run (Mason downloads tinymist).
local function check(ok, msg) if not ok then io.stderr:write("FAIL: " .. msg .. "\n"); vim.cmd("cquit 1") end end
local dir = vim.fn.tempname(); vim.fn.mkdir(dir); vim.fn.mkdir(dir .. "/.git") -- root marker
local f = dir .. "/doc.typ"
vim.fn.writefile({ "= Title", "#let   x  =  1", "Hello #x" }, f)
vim.cmd("cd " .. dir)
vim.cmd("edit " .. f)
local pkg = require("mason-registry").get_package("tinymist")
if not pkg:is_installed() then
  local done = false
  pkg:install():once("closed", function() done = true end)
  check(vim.wait(300000, function() return done end, 500) and pkg:is_installed(), "tinymist install failed")
end
check(vim.wait(10000, function() return vim.lsp.is_enabled("tinymist") end, 100), "tinymist not auto-enabled after install")
vim.cmd("edit!")
check(vim.wait(60000, function() return #vim.lsp.get_clients({ bufnr = 0, name = "tinymist" }) > 0 end, 200), "tinymist never attached")
local buf = vim.api.nvim_get_current_buf()
check(vim.fn.maparg("<leader>tp", "n", false, true).buffer == 1, "<leader>tp buffer keymap")
check(vim.fn.maparg("<leader>tu", "n", false, true).buffer == 1, "<leader>tu buffer keymap")
check(vim.fn.exists(":LspTinymistExportPdf") == 2, ":LspTinymistExportPdf missing")
-- formatting is registered dynamically; wait for it, then save and expect a format + PDF export
check(vim.wait(30000, function() return #vim.lsp.get_clients({ bufnr = buf, method = "textDocument/formatting" }) > 0 end, 200), "formatting never registered")
vim.cmd("write")
vim.wait(500)
local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
check(lines[2] == "#let x = 1", "typstyle did not format: " .. vim.inspect(lines))
check(vim.wait(30000, function() return vim.uv.fs_stat(dir .. "/doc.pdf") ~= nil end, 200), "PDF not exported on save")
vim.cmd("LspTinymistExportSvg")
check(vim.wait(30000, function() return #vim.fn.glob(dir .. "/doc*.svg", false, true) > 0 end, 200), ":LspTinymistExportSvg produced nothing")
-- pin/unpin commands must not error
vim.api.nvim_feedkeys(vim.keycode("<leader>tp"), "x", false)
vim.api.nvim_feedkeys(vim.keycode("<leader>tu"), "x", false)
print("phase4 e2e OK")
