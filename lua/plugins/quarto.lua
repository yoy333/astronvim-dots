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
    local function insert_chunk(lang)
      local row = vim.api.nvim_win_get_cursor(0)[1]
      vim.api.nvim_buf_set_lines(
        0,
        row,
        row,
        false,
        { "", "```{" .. lang .. "}", "", "```", "" }
      )
      vim.api.nvim_win_set_cursor(0, { row + 3, 0 })
      vim.cmd("startinsert")
    end

    local function insert_markdown()
      local row = vim.api.nvim_win_get_cursor(0)[1]
      local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
      for i = row, 1, -1 do
        if lines[i]:match("^```{") then
          for j = row, #lines do
            if lines[j]:match("^```%s*$") then
              row = j
              break
            end
          end
          break
        elseif lines[i]:match("^```%s*$") and i ~= row then
          break
        end
      end
      vim.api.nvim_buf_set_lines(0, row, row, false, { "", "", "" })
      vim.api.nvim_win_set_cursor(0, { row + 2, 0 })
      vim.cmd("startinsert")
    end

    vim.keymap.set(
      "n",
      "<localleader>cm",
      insert_markdown,
      { desc = "Insert markdown block" }
    )
    vim.keymap.set(
      "n",
      "<localleader>cp",
      function() insert_chunk("python") end,
      { desc = "Insert python chunk" }
    )
    vim.keymap.set(
      "n",
      "<localleader>cr",
      function() insert_chunk("r") end,
      { desc = "Insert r chunk" }
    )
    vim.keymap.set(
      "n",
      "<localleader>cb",
      function() insert_chunk("bash") end,
      { desc = "Insert bash chunk" }
    )
    vim.keymap.set(
      "n",
      "<localleader>cj",
      function() insert_chunk("julia") end,
      { desc = "Insert julia chunk" }
    )

    vim.keymap.set(
      "n",
      "<localleader>ri",
      ":MoltenInterrupt<CR>",
      { desc = "Interrupt" }
    )
  end,
}
