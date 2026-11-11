return { -- Colorscheme
  "folke/tokyonight.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    vim.o.background = "dark" -- use "light" for a lighter theme
    vim.cmd.colorscheme("tokyonight")
  end,
}
