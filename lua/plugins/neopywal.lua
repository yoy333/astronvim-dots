if true then return {} end
return {
  "RedsXDD/neopywal.nvim",
  name = "neopywal",
  lazy = false,
  priority = 1000,
  opts = {
    use_palette = "wallust",
  },
  config = function(_, opts)
    require("neopywal").setup(opts)
    vim.cmd.colorscheme("neopywal")
  end,
}
