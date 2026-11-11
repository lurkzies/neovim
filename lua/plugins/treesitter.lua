-- nvim-treesitter `main` branch (Neovim 0.12+): a full rewrite. Parsers are installed with
-- install{}; highlighting is Neovim's own vim.treesitter.start(). Upstream README: this plugin
-- does not support lazy-loading. Requires tree-sitter-cli >= 0.26.1 and a C compiler.
return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  opts = {
    languages = { "lua", "python", "javascript", "typescript", "c", "cpp", "html", "css", "nix", "typst" },
  },
  config = function(_, opts)
    require("nvim-treesitter").install(opts.languages) -- async, no-op if already installed
    vim.api.nvim_create_autocmd("FileType", {
      pattern = opts.languages,
      callback = function(args)
        pcall(vim.treesitter.start, args.buf) -- silently skip until the parser has finished installing
      end,
    })
  end,
}
