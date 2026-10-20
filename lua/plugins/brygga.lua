return {
  "ThorstenRhau/brygga.nvim",
  version = "*",
  lazy = false,
  opts = {},
  keys = {
    { "<leader>j", desc = "Claude (brygga)" },
    { "<leader>jj", "<cmd>Brygga start<CR>", desc = "Brygga start" },
    { "<leader>jx", "<cmd>Brygga stop<CR>", desc = "Brygga stop" },
    { "<leader>jc", "<cmd>Brygga status<CR>", desc = "Brygga status" },
    { "<leader>jf", "<cmd>Brygga send<CR>", desc = "Send file to Claude" },
    { "<leader>jf", ":Brygga send<CR>", mode = "x", desc = "Send selection to Claude" },
  },
}
