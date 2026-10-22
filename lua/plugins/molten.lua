return {
  {
    "benlubas/molten-nvim",
    ft = { "python", "quarto" },
    version = "^1.0.0", -- pin to latest major version for stability
    dependencies = { "3rd/image.nvim" },
    build = ":UpdateRemotePlugins",
    init = function()
      vim.g.molten_image_provider = "image.nvim"
      vim.g.molten_output_win_max_height = 20

      vim.api.nvim_create_autocmd("User", {
        pattern = "MoltenKernelReady",
        desc = "Automatically sync Jupyter kernel working directory with the active file",
        callback = function()
          -- Get the absolute directory of the currently active file
          local file_dir = vim.fn.expand("%:p:h")

          -- Escape single quotes in the path to prevent Python syntax errors
          file_dir = file_dir:gsub("'", "\\'")

          -- Silently force the Python kernel to change its working directory
          vim.cmd(
            string.format(
              "MoltenEvaluateArgument import os; os.chdir('%s')",
              file_dir
            )
          )
        end,
      })
    end,
    keys = {
      {
        -- Change this mapping to whatever you prefer to initialize Molten
        "<localleader>mi",
        function()
          local file_dir = vim.fn.expand("%:p:h")
          local project_root = vim.fn.getcwd()

          -- find venv
          local venv = vim.fs.find(
            ".venv",
            { path = project_root, upward = true, type = "directory" }
          )[1]
          if not venv then
            vim.notify(
              "No .venv found above " .. project_root,
              vim.log.levels.ERROR
            )
            return
          end

          local python = venv .. "/bin/python"
          local name =
            vim.fs.basename(vim.fs.dirname(venv)):gsub("[^%w%.%-_]", "-")
          local spec = vim.fn.expand("~/.local/share/jupyter/kernels/")
            .. name:lower()

          if not vim.uv.fs_stat(spec) then
            vim.fn.system({ python, "-c", "import ipykernel" })
            if vim.v.shell_error ~= 0 then
              vim.notify(
                "Installing ipykernel into " .. venv,
                vim.log.levels.INFO
              )
              vim.fn.system({
                "uv",
                "pip",
                "install",
                "--python",
                python,
                "ipykernel",
              })
              if vim.v.shell_error ~= 0 then
                vim.fn.system({ python, "-m", "pip", "install", "ipykernel" })
              end
            end
            local out = vim.fn.system({
              python,
              "-m",
              "ipykernel",
              "install",
              "--user",
              "--name",
              name,
            })
            if vim.v.shell_error ~= 0 then
              vim.notify(
                "Kernel registration failed:\n" .. out,
                vim.log.levels.ERROR
              )
              return
            end
          end

          vim.cmd("lcd " .. file_dir)
          vim.cmd("MoltenInit " .. name:lower())
          vim.cmd("lcd " .. project_root)

          vim.notify(
            "Molten initialized with kernel " .. name,
            vim.log.levels.INFO
          )
        end,
        desc = "Initialize Molten Kernel (Project Root)",
        ft = { "python", "quarto" },
      },
      {
        "<localleader>mo",
        ":noautocmd MoltenEnterOutput<CR>",
        desc = "Enter Molten Output",
        ft = { "python", "quarto" },
      },
    },
  },
  {
    "3rd/image.nvim",
    opts = {
      backend = "kitty", -- requires Kitty or Ghostty terminal
      integrations = {},
      max_width = 100,
      max_height = 12,
      max_height_window_percentage = math.huge,
      max_width_window_percentage = math.huge,
      window_overlap_clear_enabled = true,
    },
  },
}
