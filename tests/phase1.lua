local function check(ok, msg) if not ok then io.stderr:write("FAIL: " .. msg .. "\n"); vim.cmd("cquit 1") end end
local names = {}
for _, p in ipairs(require("lazy").plugins()) do names[p.name] = true end
for _, n in ipairs({ "nvim-treesitter", "vim-fugitive", "tokyonight.nvim", "nvim-cmp", "telescope.nvim", "nvim-tree.lua", "vim-be-good", "mason.nvim", "mason-lspconfig.nvim" }) do
  check(names[n], "plugin spec not loaded: " .. n)
end
check((vim.g.colors_name or ""):find("^tokyonight"), "colorscheme not tokyonight")
check(vim.o.relativenumber, "general.lua not loaded")
print("phase1 OK")
