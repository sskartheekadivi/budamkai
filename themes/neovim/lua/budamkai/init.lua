-- budamkai for Neovim
-- Entry point for require("budamkai").setup() and require("budamkai").load()

local M = {}

---Load the color scheme without running setup().
---Called by colors/budamkai.lua.
function M.load()
  if vim.g.colors_name then
    vim.cmd("hi clear")
  end
  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end

  vim.g.colors_name  = "budamkai"
  vim.o.termguicolors = true
  vim.o.background    = "dark"

  require("budamkai.highlights").setup()
end

---Optional setup function for use with lazy.nvim's config key.
---Accepts an opts table for future extension; currently applies the scheme.
---@param opts? table
function M.setup(opts)
  _ = opts  -- reserved
  M.load()
end

return M
