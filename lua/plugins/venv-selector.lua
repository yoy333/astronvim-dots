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
  opts = {},
  keys = {
    { "<leader>vs", "<cmd>VenvSelect<cr>", desc = "Select VirtualEnv" },
  },
}
