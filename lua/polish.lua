-- if true then return end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE

-- This will run last in the setup process.
-- This is just pure lua so anything that doesn't
-- fit in the normal config locations above can go here
local show_warnings = true

vim.keymap.set("n", "<Leader>uw", function()
  show_warnings = not show_warnings

  if not show_warnings then
    vim.diagnostic.config({
      virtual_text = { severity = nil },
      underline = { severity = nil },
      virtual_lines = { severity = nil },
    })
    return
  end

  -- Modern Neovim way to filter out warnings
  vim.diagnostic.config({
    virtual_text = {
      severity = { min = vim.diagnostic.severity.ERROR }, -- Hides WARNING, INFO, HINT
    },
    underline = {
      severity = { min = vim.diagnostic.severity.ERROR },
    },
    virtual_lines = {
      severity = { min = vim.diagnostic.severity.ERROR },
    },
  })
end, { desc = "Toggle warning diagnostics" })
