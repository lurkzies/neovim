# [] lurkzies' neovim config ⌨️
> *My Neovim Configuration!*

## [] Features ✨

- Syntax highlighting
- Version control (Git integration)
- Autocompletion for multiple languages
- Dark, but colourful theme
- Fuzzy file finding
- File explorer tree
- Relative line numbers
- Tab indentation set to two spaces
- Most keymaps are default, besides a couple for Nvim-Tree and Telescope (see /lua/general.lua)
- Removed arrow keys for movement in all modes

## [] Installation ⚙️

### [] Dependencies

- git
- npm
- unzip
- curl, tar
- a C compiler (gcc/clang)
- [`tree-sitter-cli`](https://github.com/tree-sitter/tree-sitter/blob/master/crates/cli/README.md) ≥ 0.26.1 (from your package manager, not npm) – nvim-treesitter's `main` branch compiles parsers locally

### [] Steps to Install on Linux and Windows

1. Install [Neovim](https://neovim.io/) (version 0.12+ recommended; the config uses 0.11+ APIs).
2. Clone this repository into your Neovim config directory:

    ```bash
    # On Linux:
    git clone https://github.com/lurkzies/neovim ~/.config/nvim
    ```

    ```powershell
    # On Windows:
    git clone https://github.com/lurkzies/neovim ~\AppData\Local\nvim # PowerShell
    git clone https://github.com/lurkzies/neovim C:\Users\YOUR_USER\AppData\Local\nvim # cmd
    ```

3. Open Neovim (`nvim`). Plugins will automatically install via Lazy.nvim on first launch.

## [] Plugins 🔌

**Plugin Manager:** [Lazy.nvim](https://github.com/folke/lazy.nvim)
**Theme:** [TokyoNight](https://github.com/folke/tokyonight.nvim)

**Plugins:**
- [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) (`main` branch, Neovim 0.12+) – Parser installation and queries; highlighting is started with `vim.treesitter.start()`. On the very first launch parsers install in the background, so reopen a file if it isn't highlighted yet
- [vim-fugitive](https://github.com/tpope/vim-fugitive) – A Git integration plugin (allows Git commands and status inside Neovim)
- [nvim-cmp](https://github.com/hrsh7th/nvim-cmp) – An autocompletion engine for Neovim, providing intelligent code completion suggestions. This is used in tandem with LuaSnip (snippet engine) and additional completion sources.
- [Mason.nvim](https://github.com/mason-org/mason.nvim) + [mason-lspconfig.nvim](https://github.com/mason-org/mason-lspconfig.nvim) – Install language servers and enable them through Neovim’s native `vim.lsp.config` / `vim.lsp.enable`.
- [nvim-telescope](https://github.com/nvim-telescope/telescope.nvim) – Fuzzy finder plugin for quick file searching, text grep, and other finder UI functionality
- [nvim-tree.lua](https://github.com/nvim-tree/nvim-tree.lua) – File explorer tree plugin, providing a file browsing side panel
- [vim-be-good](https://github.com/ThePrimeagen/vim-be-good) – A game plugin to practice Vim motions and improve editing speed

## [] LSP 🔡

The configuration integrates multiple language servers to provide IDE features (like autocompletion, go-to-definition, linting) for various languages. Out-of-the-box, it ensures support for:

- C/C++ ([Clangd](https://github.com/clangd/clangd))
- Python ([Pyright](https://github.com/microsoft/pyright))
- Lua ([Lua Language Server](https://github.com/LuaLS/lua-language-server))
- JavaScript/TypeScript ([TypeScript Language Server](https://github.com/typescript-language-server/typescript-language-server))
- HTML ([VSCode HTML Language Service](https://github.com/microsoft/vscode-html-languageservice))
- CSS ([VSCode CSS Language Service](https://github.com/microsoft/vscode-css-languageservice))
- Nix ([nil](https://github.com/oxalica/nil))
- Docker Compose ([Docker Compose Language Service](https://github.com/microsoft/compose-language-service))
