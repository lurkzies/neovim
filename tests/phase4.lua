local function check(ok, msg) if not ok then io.stderr:write("FAIL: " .. msg .. "\n"); vim.cmd("cquit 1") end end
local plugs = require("lazy.core.config").plugins
local mlc = plugs["mason-lspconfig.nvim"]
check(vim.tbl_contains(mlc.opts.ensure_installed, "tinymist"), "tinymist in ensure_installed")
local tp = plugs["typst-preview.nvim"]
check(tp and tp.version == "1.*", "typst-preview.nvim with version 1.*")
require("lazy").load({ plugins = { "mason-lspconfig.nvim" } })
local s = vim.lsp.config.tinymist.settings
check(s and s.formatterMode == "typstyle", "formatterMode typstyle")
check(s.exportPdf == "onSave", "exportPdf onSave")
check(s.semanticTokens == "disable", "semanticTokens disable")
local d = vim.fn.tempname(); vim.fn.mkdir(d); vim.fn.writefile({ "= T" }, d .. "/a.typ")
vim.cmd("edit " .. d .. "/a.typ")
local m = vim.fn.maparg("<leader>tv", "n", false, true)
check(m.buffer == 1 and (m.rhs or ""):find("TypstPreviewToggle"), "<leader>tv should toggle the preview in typst buffers")
vim.cmd("edit " .. vim.fn.tempname() .. ".lua")
check(vim.fn.maparg("<leader>tv", "n") == "", "<leader>tv must not exist outside typst buffers")
print("phase4 OK")
