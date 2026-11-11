-- LSP: Neovim 0.11+ native config (vim.lsp.config / vim.lsp.enable).
-- mason-lspconfig >= 2 installs servers (ensure_installed) and calls
-- vim.lsp.enable() for every installed server (automatic_enable = true).
return {
  {
    "mason-org/mason-lspconfig.nvim",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "mason-org/mason.nvim",
      "neovim/nvim-lspconfig", -- provides the lsp/<server>.lua defaults
      "hrsh7th/cmp-nvim-lsp",
    },
    opts = {
      ensure_installed = {
        "lua_ls",
        "ts_ls",
        "clangd",
        "pyright",
        "html",
        "cssls",
        "docker_compose_language_service",
        "tinymist", -- Typst (bundles the compiler and typstyle)
      },
    },
    config = function(_, opts)
      require("mason").setup()

      -- Shared by every server
      vim.lsp.config("*", {
        capabilities = require("cmp_nvim_lsp").default_capabilities(),
      })

      -- Per-server settings
      vim.lsp.config("lua_ls", {
        settings = { Lua = { diagnostics = { globals = { "vim" } } } },
      })
      vim.lsp.config("ts_ls", {
        settings = {
          typescript = { format = { indentSize = 2, tabSize = 2 } },
          javascript = { format = { indentSize = 2, tabSize = 2 } },
        },
      })

      -- Typst. Formatting/export settings go in `settings`; do NOT set on_attach here: it would
      -- replace nvim-lspconfig's lsp/tinymist.lua on_attach, which defines :LspTinymist* commands.
      vim.lsp.config("tinymist", {
        settings = {
          formatterMode = "typstyle",
          exportPdf = "onSave",
          semanticTokens = "disable",
        },
      })

      -- Optional Nix LSP (not installed through Mason)
      if vim.fn.executable("nil") == 1 then
        vim.lsp.config("nil_ls", { root_markers = { "flake.nix", ".git" } })
        vim.lsp.enable("nil_ls")
      end

      require("mason-lspconfig").setup(opts)

      -- Keymaps + format-on-save, per attached buffer
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
        callback = function(args)
          local bufnr = args.buf
          local o = { buffer = bufnr }
          vim.keymap.set("n", "gd", vim.lsp.buf.definition, o)
          vim.keymap.set("n", "K", vim.lsp.buf.hover, o)
          vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, o)
          vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, o)
          vim.keymap.set("n", "<leader>gr", vim.lsp.buf.references, o)
          vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, o)
          vim.keymap.set("n", "<leader>f", function() vim.lsp.buf.format({ async = true }) end, o)

          -- tinymist: pin/unpin the main file of a multi-file Typst project
          -- (tinymist editors/neovim/README.md; vim.v.null, not nil, unpins)
          local client = vim.lsp.get_client_by_id(args.data.client_id)
          if client and client.name == "tinymist" then
            vim.keymap.set("n", "<leader>tp", function()
              client:exec_cmd({
                title = "pin",
                command = "tinymist.pinMain",
                arguments = { vim.api.nvim_buf_get_name(bufnr) },
              }, { bufnr = bufnr })
            end, { buffer = bufnr, desc = "[T]inymist [P]in main file" })
            vim.keymap.set("n", "<leader>tu", function()
              client:exec_cmd({
                title = "unpin",
                command = "tinymist.pinMain",
                arguments = { vim.v.null },
              }, { bufnr = bufnr })
            end, { buffer = bufnr, desc = "[T]inymist [U]npin main file" })
          end

          -- Capability is checked at save time, not attach time: some servers
          -- (e.g. tinymist) register formatting dynamically after attaching.
          vim.api.nvim_create_autocmd("BufWritePre", {
            group = vim.api.nvim_create_augroup("LspFormat." .. bufnr, { clear = true }),
            buffer = bufnr,
            callback = function()
              if #vim.lsp.get_clients({ bufnr = bufnr, method = "textDocument/formatting" }) > 0 then
                vim.lsp.buf.format({ bufnr = bufnr, async = false })
              end
            end,
          })
        end,
      })
    end,
  },
}
