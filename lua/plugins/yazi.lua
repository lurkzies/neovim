return { -- Yazi file manager in a floating window
  "mikavilpas/yazi.nvim",
  version = "*",
  event = "VeryLazy",
  dependencies = { { "nvim-lua/plenary.nvim", lazy = true } },
  keys = {
    { "<leader>e", mode = { "n", "v" }, "<cmd>Yazi<cr>", desc = "Yazi at current file" },
    { "<leader>cw", "<cmd>Yazi cwd<cr>", desc = "Yazi at working directory" },
    { "<c-up>", "<cmd>Yazi toggle<cr>", desc = "Resume last Yazi session" },
  },
  init = function()
    vim.g.loaded_netrwPlugin = 1 -- netrw would grab `nvim <dir>` before yazi.nvim can
  end,
  opts = {
    open_for_directories = true, -- `nvim .` opens yazi instead of netrw
    keymaps = { show_help = "<f1>" },
  },
}
