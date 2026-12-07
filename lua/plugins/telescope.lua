return { -- Telescope
  "nvim-telescope/telescope.nvim",
  cmd = "Telescope",
  tag = "0.1.8",
  dependencies = { "nvim-lua/plenary.nvim", "nvim-tree/nvim-web-devicons" },
  config = function()
    require("telescope").setup({
      defaults = {
        layout_config = { vertical = { width = 0.5 } },
      },
    })
  end,
}
