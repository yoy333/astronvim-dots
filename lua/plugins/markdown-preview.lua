return {
  "iamcco/markdown-preview.nvim",
  cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
  build = "cd app && npm install",
  init = function() vim.g.mkdp_filetypes = { "markdown" } end,
  ft = { "markdown", "md" },
  keys = {
    {
      "<localleader>mp",
      ":MarkdownPreviewToggle<CR>",
      desc = "toggle markdown preview",
      ft = "markdown",
    },
  },
}
