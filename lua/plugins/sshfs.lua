---@type LazySpec
return {
  "uhs-robert/sshfs.nvim",
  lazy = true,

  -- lazy loading via key doesn't work w/ this plugin for some reason
  -- I think it has to do with the fact that spec merging doesn't work well
  init = function()
    vim.keymap.set("n", "<leader>m", function()
      vim.keymap.del("n", "<leader>m")
      require("lazy").load({ plugins = { "sshfs.nvim" } })
      vim.api.nvim_feedkeys(vim.keycode("<leader>m"), "m", false)
      vim.notify("loaded sshfs")
    end, { desc = "sshfs" })
  end,

  opts = {
    -- Refer to the configuration section below
    -- or leave empty for defaults
    mounts = {
      base_dir = vim.fn.expand("$HOME") .. "/.mnt", -- where remote mounts are created
    },
    host_paths = {
      ["ynez"] = "/home/ColinDoherty/AI/chess-interp/",
      ["temescal"] = "/home/ColinDoherty/AI/chess-interp/",
    },
  },
}
