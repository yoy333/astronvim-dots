---@type LazySpec
return {
  "linux-cultist/venv-selector.nvim",
  lazy = true,
  dependencies = {
    "neovim/nvim-lspconfig",
    "folke/snacks.nvim",
  },
  cmd = "VenvSelect",
  branch = "main",
  opts = {
    search = {},
  },
  keys = {
    {
      "<localleader>vv",
      "<cmd>VenvSelect<cr>",
      desc = "Select VirtualEnv",
      ft = { "python", "quarto" },
    },
  },
}
