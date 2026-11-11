return { -- Live web preview for Typst (:TypstPreview). Downloads its own tinymist binary,
  -- independent of the language server installed by Mason.
  "chomosuke/typst-preview.nvim",
  ft = "typst",
  version = "1.*",
  keys = {
    { "<leader>tv", "<cmd>TypstPreviewToggle<cr>", ft = "typst", desc = "[T]ypst [V]iew: toggle preview" },
  },
  opts = {},
}
