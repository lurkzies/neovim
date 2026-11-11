-- Needs network on first run (Mason downloads lua_ls).
local function check(ok, msg) if not ok then io.stderr:write("FAIL: " .. msg .. "\n"); vim.cmd("cquit 1") end end
vim.cmd("edit " .. vim.fn.getcwd() .. "/tests/_tmp_fmt.lua")
-- mason-lspconfig skips ensure_installed in headless mode (init.lua: `not platform.is_headless`),
-- so install lua_ls explicitly; automatic_enable then enables it on install success.
local pkg = require("mason-registry").get_package("lua-language-server")
if not pkg:is_installed() then
  local done = false
  pkg:install():once("closed", function() done = true end)
  check(vim.wait(300000, function() return done end, 500) and pkg:is_installed(), "lua-language-server install failed")
end
vim.cmd("edit") -- re-run FileType so the now-enabled server starts for this buffer
vim.api.nvim_buf_set_lines(0, 0, -1, false, { "local   x  =  1", "print(x)" })
local ok = vim.wait(180000, function() return #vim.lsp.get_clients({ bufnr = 0, name = "lua_ls" }) > 0 end, 500)
check(ok, "lua_ls never attached")
check(vim.fn.maparg("gd", "n", false, true).buffer == 1, "gd buffer keymap")
local fmt = vim.api.nvim_get_autocmds({ event = "BufWritePre", group = "LspFormat." .. vim.api.nvim_get_current_buf() })
check(#fmt == 1, "BufWritePre format autocmd, got " .. #fmt)
vim.cmd("write")
print("phase2 e2e OK: " .. vim.inspect(vim.api.nvim_buf_get_lines(0, 0, -1, false)))
os.remove(vim.fn.getcwd() .. "/tests/_tmp_fmt.lua")
