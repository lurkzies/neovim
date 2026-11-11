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
