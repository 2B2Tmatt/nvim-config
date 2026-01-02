require "nvchad.options"

-- add yours here!

-- local o = vim.o
-- o.cursorlineopt ='both' -- to enable cursorline!
vim.api.nvim_create_autocmd("FileType", {
  pattern = "go",
  callback = function()
    vim.opt_local.tabstop = 8      -- how wide a tab *looks*
    vim.opt_local.shiftwidth = 8   -- >> << alignment
    vim.opt_local.expandtab = false
  end,
})

