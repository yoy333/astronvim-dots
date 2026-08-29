return {
  "quarto-dev/quarto-nvim",
  lazy = true,
  cmd = "RemoteSession",
  ft = { "quarto" },
  dependencies = {
    "jmbuhr/otter.nvim", -- LSP for embedded code chunks
    "nvim-treesitter/nvim-treesitter", -- already have this via AstroNvim
    "neovim/nvim-lspconfig", -- already have this via AstroNvim
    "hrsh7th/nvim-cmp", -- already have this via AstroNvim
  },
  opts = {
    lspFeatures = {
      enabled = true,
      languages = { "python", "r" }, -- "julia", etc. if you use them
      chunks = "curly",
      diagnostics = { enabled = true },
      completion = { enabled = true },
    },
    codeRunner = {
      enabled = true,
      default_method = "molten",
      ft_runners = { python = "molten" },
    },
  },
  config = function(_, opts)
    require("quarto").setup(opts)

    -- if vim.bo.filetype == "quarto" then require("quarto").activate() end

    -- handle all future quarto buffers
    vim.api.nvim_create_autocmd("FileType", {
      pattern = "quarto",
      callback = function() require("quarto").activate() end,
    })

    local runner = require("quarto.runner")
    vim.keymap.set(
      "n",
      "<localleader>rr",
      runner.run_cell,
      { desc = "Run cell" }
    )
    vim.keymap.set(
      "n",
      "<localleader>ra",
      runner.run_above,
      { desc = "Run cell and above" }
    )
    vim.keymap.set(
      "n",
      "<localleader>rA",
      runner.run_all,
      { desc = "Run all cells" }
    )
    vim.keymap.set(
      "n",
      "<localleader>rl",
      runner.run_line,
      { desc = "Run line" }
    )
    vim.keymap.set(
      "n",
      "<localleader>ri",
      ":MoltenInterrupt<CR>",
      { desc = "Interrupt" }
    )
  end,
}
