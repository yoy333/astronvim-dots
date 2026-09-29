return {
  "mvllow/modes.nvim",
  enabled = false,
  event = "BufEnter",
  tag = "v0.2.1",
  config = function(_, opts) require("modes").setup(opts) end,
  opts = {
    ignore = {
      "snacks_dashboard",
      "snacks_picker_input",
    },
  },
}
