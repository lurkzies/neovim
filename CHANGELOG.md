# Changelog

## yazi (2026-12-07)

| Change | Why | Upstream source |
|---|---|---|
| nvim-tree.lua removed; yazi.nvim added, `<leader>e` opens Yazi (`<leader>cw` at cwd, `<C-Up>` resumes) | Yazi replaces the side-panel tree as the file explorer | yazi.nvim `README.md` |
| `open_for_directories = true`, netrw disabled in `init` | `nvim <dir>` opens Yazi; netrw would otherwise claim the directory buffer first | yazi.nvim `README.md` (replacing netrw) |
| nvim-web-devicons moved to telescope.nvim's `dependencies` | It was only pulled in by nvim-tree; Telescope uses it for file icons when present | telescope.nvim `README.md` |

## typst-modernize (2026-11-10) — requires Neovim 0.12+

| Change | Why | Upstream source |
|---|---|---|
| `lazy-lock.json` tracked | Unpinned plugins caused config drift | — |
| `lua/plugins/*.lua` are real lazy specs (`import = "plugins"`) | They were never `require`d (dead duplicates) | lazy.nvim spec docs |
| `vim.loop` → `vim.uv`; colorscheme set once | Deprecated alias; duplicate setup | Neovim `runtime/doc/deprecated.txt` (`vim.loop` → `vim.uv`) |
| lsp-zero removed | Upstream: "Project status: Dead." | lsp-zero.nvim `README.md` |
| mason / mason-lspconfig from `mason-org/*`, `automatic_enable`, `vim.lsp.config` / `vim.lsp.enable` | mason-lspconfig ≥ 2 needs Neovim ≥ 0.11 and replaces handlers/auto-install with `automatic_enable`; `require("lspconfig")[x].setup` is deprecated | mason-lspconfig.nvim `README.md`, `lua/mason-lspconfig/settings.lua`; nvim-lspconfig `README.md` |
| Format-on-save checks capability inside `BufWritePre`; keymaps in `LspAttach` | tinymist registers formatting dynamically after attach; old `on_attach = lsp.on_attach` was a bug | tinymist `editors/neovim/README.md` (Formatting) |
| nvim-treesitter `main` branch, `lazy = false`, `install{}` + `vim.treesitter.start()` | `master` is frozen and unsupported on 0.12; `main` does not support lazy-loading | nvim-treesitter `README.md` (both branches) |
| Typst: tinymist (typstyle, `exportPdf = "onSave"`), typst-preview.nvim, `<leader>tp`/`<leader>tu` | Requested feature | tinymist `editors/neovim/README.md`, typst-preview.nvim `README.md` |

Tests: `tests/run.sh tests/<file>.lua` (isolated XDG dirs under `~/.cache/nvim-config-tests`).

### Not verified from a first-party source
- Mermaid via `mmdc` 12.2.0 was verified: default SVGs lose all text in Typst (foreignObject, typst#1421); with `htmlLabels: false` labels render. Verified on a flowchart only; other diagram types untested.
- `@preview/merman` (Route A): package not inspected. Typst version requirement only checked indirectly.
- Wider `root_markers` (e.g. `typst.toml`): no upstream doc found, so left at lspconfig's `.git` default.
- Windows install path and zathura/PDF-viewer flow (not tested).
- First launch: `ensure_installed` is skipped by mason-lspconfig in headless mode (`lua/mason-lspconfig/init.lua`), so installs were exercised by calling Mason directly in tests. In a normal UI session on first launch, servers/parsers install in the background; reopen the file.
- nvim-treesitter `master` README says `main` "will become the default branch in the future", but a fresh clone's default branch is `main` (observed).
