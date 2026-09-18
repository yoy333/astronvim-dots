-- AstroNvim's lazy_snapshot pins aerial to `^2.2`, but 2.x uses the old
-- `iter_matches(..., { all = false })` API that Neovim 0.12 removed, which
-- crashes the treesitter backend. 4.x requires nvim 0.12+ and fixes it.
return {
  "stevearc/aerial.nvim",
  version = "^4",
}
