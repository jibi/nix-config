-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua

vim.opt.clipboard = "unnamedplus"
vim.opt.listchars:append({ tab = "  " })

vim.g.haskell_tools = {
  hls = {
    capabilities = {
      workspace = {
        didChangeWatchedFiles = {
          dynamicRegistration = true,
        },
      },
    },
  },
}

-- Trim the trailing padding Snacks adds to single-character gutter signs.
function _G.CompactStatuscolumn()
  local column = require("snacks.statuscolumn").get()
  column = column:gsub(" (%%%*%%T)$", "%1")
  return (column:gsub("(%d)   (%%T)$", "%1  %2"))
end

vim.opt.statuscolumn = "%!v:lua.CompactStatuscolumn()"
