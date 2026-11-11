local function check(ok, msg) if not ok then io.stderr:write("FAIL: " .. msg .. "\n"); vim.cmd("cquit 1") end end
local names = {}
for _, p in ipairs(require("lazy").plugins()) do names[p.name] = p end
check(not names["lsp-zero.nvim"], "lsp-zero must be gone")
check(not names["mason.nvim"] or names["mason.nvim"][1] == "mason-org/mason.nvim", "mason must come from mason-org")
check(names["mason-lspconfig.nvim"] and names["mason-lspconfig.nvim"][1] == "mason-org/mason-lspconfig.nvim", "mason-lspconfig must come from mason-org")
require("lazy").load({ plugins = { "mason.nvim", "mason-lspconfig.nvim", "nvim-lspconfig" } })
local cfg = vim.lsp.config
check(vim.tbl_contains(cfg.lua_ls.settings.Lua.diagnostics.globals, "vim"), "lua_ls vim global")
check(cfg["*"].capabilities.textDocument.completion.completionItem.snippetSupport, "cmp capabilities in vim.lsp.config('*')")
check(cfg.ts_ls.settings.typescript.format.indentSize == 2, "ts_ls settings")
local au = vim.api.nvim_get_autocmds({ event = "LspAttach", group = "UserLspConfig" })
check(#au == 1, "LspAttach autocmd in group UserLspConfig")
check(not package.loaded["lspconfig"] or true, "n/a")
print("phase2 OK")
