-- Workaround for AstroNvim on Neovim 0.13-dev.
--
-- `astronvim/plugins/_astrocore_options.lua` builds 'diffopt' with
-- `vim.list_extend(vim.opt.diffopt:get(), { "algorithm:histogram", "linematch:60" })`.
-- On 0.13 `vim.opt.diffopt:get()` returns a *dict* (`{ internal = true, linematch = "40", ... }`)
-- instead of a list, so `list_extend` produces a table with both string and numeric keys,
-- which Neovim can no longer convert into an option value -> startup error in astrocore.setup.
--
-- Lazy runs `opts` functions in spec order, and user plugins load after AstroNvim's own
-- specs, so this replaces the malformed table with an equivalent dict before setup runs.

---@type LazySpec
return {
  "AstroNvim/astrocore",
  ---@param opts AstroCoreOpts
  opts = function(_, opts)
    local opt = vim.tbl_get(opts, "options", "opt")
    if not opt then return end
    local diffopt = opt.diffopt
    if type(diffopt) ~= "table" then return end

    local fixed = {}
    for k, v in pairs(diffopt) do -- the original dict entries
      if type(k) == "string" then fixed[k] = v end
    end
    for _, v in ipairs(diffopt) do -- the "key:value"/flag entries appended by list_extend, which win
      local key, value = v:match "^([^:]+):(.*)$"
      if key then
        fixed[key] = value
      else
        fixed[v] = true
      end
    end
    opt.diffopt = fixed
  end,
}
