-- if true then return {} end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE

-- AstroCore provides a central place to modify mappings, vim options, autocommands, and more!
-- Configuration documentation can be found with `:h astrocore`
-- NOTE: We highly recommend setting up the Lua Language Server (`:LspInstall lua_ls`)
--       as this provides autocomplete and documentation while editing

---@type LazySpec
return {
  "AstroNvim/astrocore",
  ---@type AstroCoreOpts
  opts = {
    -- Configure core features of AstroNvim
    features = {
      large_buf = { size = 1024 * 256, lines = 10000 }, -- set global limits for large files for disabling features like treesitter
      autopairs = true, -- enable autopairs at start
      cmp = true, -- enable completion at start
      diagnostics = { virtual_text = true, virtual_lines = false }, -- diagnostic settings on startup
      highlighturl = true, -- highlight URLs at start
      notifications = true, -- enable notifications at start
    },
    -- Diagnostics configuration (for vim.diagnostics.config({...})) when diagnostics are on
    diagnostics = {
      virtual_text = true,
      virtual_lines = false,
      -- only underline ERROR and WARN; leave INFO/HINT unmarked
      underline = { severity = { min = vim.diagnostic.severity.WARN } },
    },
    -- passed to `vim.filetype.add`
    filetypes = {
      -- see `:h vim.filetype.add` for usage
      extension = {
        foo = "fooscript",
        ipynb = "ipynb",
      },
      filename = {
        [".foorc"] = "fooscript",
      },
      pattern = {
        [".*/etc/foo/.*"] = "fooscript",
      },
    },
    -- vim options can be configured here
    options = {
      opt = { -- vim.opt.<key>
        relativenumber = true, -- sets vim.opt.relativenumber
        number = true, -- sets vim.opt.number
        spell = true, -- sets vim.opt.spell
        spelllang = "en_us",
        signcolumn = "yes", -- sets vim.opt.signcolumn to yes
        wrap = false, -- sets vim.opt.wrap
        autoindent = true,
        smartindent = false,
        scrolloff = 8, -- sets minimum numbers of lines between cursor and edge of view
      },
      g = { -- vim.g.<key>
        -- configure global vim variables (vim.g)
        -- NOTE: `mapleader` and `maplocalleader` must be set in the AstroNvim opts or before `lazy.setup`
        -- This can be found in the `lua/lazy_setup.lua` file
        python3_host_prog = "~/.venvs/neovim/.venv/bin/python3",
      },
    },
    -- Mappings can be configured through AstroCore as well.
    -- NOTE: keycodes follow the casing in the vimdocs. For example, `<Leader>` must be capitalized
    mappings = {
      -- first key is the mode
      n = {
        -- overrides comment in favor of gcc
        ["<Leader>/"] = false,

        -- Hide <leader>C from which-key, but keep the force-close function active
        ["<Leader>C"] = { desc = "which_key_ignore" },

        ["<Leader>fs"] = { "<Cmd>TermSelect<CR>", desc = "Find Terminal" },
        ["<Leader>tg"] = {
          function() require("astrocore").toggle_term_cmd("btm") end,
          desc = "ToggleTerm bottom",
        },

        ["<Leader>tc"] = {
          function()
            -- make sure a plain shell terminal exists first, so the claude
            -- terminal is never the first one
            require("toggleterm.terminal").get_or_create_term(1)

            require("astrocore").toggle_term_cmd({
              cmd = "claude",
              direction = "float",
              display_name = "claude",
            })
          end,
          desc = "ToggleTerm claude",
        },

        ["<Leader>tt"] = {
          "<Cmd>term<CR>",
          desc = "Term",
        },

        -- Map <leader>d to delete to black hole register in normal mode
        ["<leader>r"] = { '"_d', desc = "Delete to black hole" },
        -- ["<leader>rr"] = { '"_dd', desc = "Delete line to black hole" },
        -- Map x to always delete to black hole
        ["x"] = { '"_x', desc = "Delete char to black hole" },
        -- second key is the lefthand side of the map

        ["<leader>pp"] = { ":Lazy<CR>", desc = "Open Lazy UI" },

        ["<leader>s"] = { desc = "system" },
        ["<leader>ss"] = { ":restart<CR>", desc = "restart" },

        ["<leader>a"] = { desc = "tab" },
        ["<leader>ac"] = { ":tabclose<CR>", desc = "close tab" },
        ["<leader>an"] = { ":tabnew<CR>", desc = "new tab" },
        ["<leader>aa"] = { ":tabnext<CR>", desc = "next tab" },
        ["<leader>sh"] = {
          ":lua Snacks.notifier.show_history()<CR>",
          desc = "show snacks history",
        },

        -- tables with just a `desc` key will be registered with which-key if it's installed
        -- this is useful for naming menus
        -- ["<Leader>b"] = { desc = "Buffers" },

        -- setting a mapping to false will disable it
        -- ["<C-S>"] = false,
      },
      v = {
        ["<leader>r"] = { '"_d', desc = "Delete selection to black hole" },
        -- ["<leader>p"] = {}
      },
      t = {
        ["<M-t>"] = {
          function()
            -- needs to be done this wat so that hidden terminals are toggled
            -- also needs to ensure that the terminal is toggled, as this is a close only command
            local terms = require("toggleterm.terminal")
            local id = terms.get_focused_id()
            local term = id and terms.get(id, true)
            if term then term:toggle() end
          end,
          desc = "ToggleTerm Toggle Off",
        },
      },
    },

    autocmds = {
      disable_indent_in_terminal = {
        {
          event = "TermOpen",
          desc = "Disable indent guides in terminal buffers",
          callback = function(args) vim.b[args.buf].snacks_indent = false end,
        },
      },
      disable_spellcheck_in_terminal = {
        {
          event = "TermOpen",
          desc = "Disable spellcheck in terminal windows",
          callback = function() vim.opt_local.spell = false end,
        },
      },
    },
  },
}
