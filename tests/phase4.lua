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
print("phase4 OK")
