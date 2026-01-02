vim.g.base46_cache = vim.fn.stdpath "data" .. "/base46/"
vim.g.mapleader = " "
vim.wo.number = true
vim.wo.relativenumber = true

vim.keymap.set("n", "nn", "$a", {
  noremap = true,
  silent = true,
  desc = "Append at end of line",
})



local lazypath = vim.fn.stdpath "data" .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
  local repo = "https://github.com/folke/lazy.nvim.git"
  vim.fn.system { "git", "clone", "--filter=blob:none", repo, "--branch=stable", lazypath }
end

vim.opt.rtp:prepend(lazypath)

local lazy_config = require "configs.lazy"

-- load plugins
require("lazy").setup({
  {
    "NvChad/NvChad",
    lazy = false,
    branch = "v2.5",
    import = "nvchad.plugins",
  },

  { import = "plugins" },
}, lazy_config)

-- load theme
dofile(vim.g.base46_cache .. "defaults")
dofile(vim.g.base46_cache .. "statusline")

require "options"
require "autocmds"

vim.schedule(function()
  require "mappings"

vim.schedule(function()
  -- LSP hover (Shift+K)
  vim.keymap.set("n", "K", vim.lsp.buf.hover, { desc = "LSP Hover" })

  -- Show diagnostics in a float for current line
  vim.keymap.set("n", "<leader>e", function()
    vim.diagnostic.open_float(nil, { focus = false, border = "rounded" })
  end, { desc = "Line diagnostics" })

  -- Optional: show diagnostics float when you pause cursor
  vim.api.nvim_create_autocmd("CursorHold", {
    callback = function()
      vim.diagnostic.open_float(nil, { focus = false, border = "rounded" })
    end,
  })
end)

end)
