return {
  "MeanderingProgrammer/render-markdown.nvim",
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    "nvim-tree/nvim-web-devicons",
  },
  ft = { "markdown", "md" },
  opts = {},
  keys = {
    {
      "<localleader>mr",
      ":RenderMarkdown toggle<CR>",
      desc = "toggle markdown render",
      ft = "markdown",
    },
    {
      "<localleader>me",
      ":!pandoc % -V geometry:margin=1in -o %:r.pdf<CR>",
      desc = "export to pdf",
      ft = "markdown",
    },
  },
}
