require "nvchad.autocmds"

local augroup = vim.api.nvim_create_augroup("FormatOnSave", { clear = true })

vim.api.nvim_create_autocmd("BufWritePre", {
  group = augroup,
  pattern = "*.go",
  callback = function()
    vim.lsp.buf.format({ async = false })
  end,
})

vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*.go",
  callback = function()
    vim.lsp.buf.format({
      async = false,
      timeout_ms = 5000,
    })
  end,
})

-- lua/autocmds.lua

local augroup = vim.api.nvim_create_augroup("GoOnSave", { clear = true })

vim.api.nvim_create_autocmd("BufWritePre", {
  group = augroup,
  pattern = "*.go",
  callback = function()
    -- 1) Organize imports (add missing / remove unused)
    vim.lsp.buf.code_action({
      apply = true,
      context = { only = { "source.organizeImports" } },
    })

    -- 2) Format (gofmt/goimports style via gopls)
    vim.lsp.buf.format({ async = false, timeout_ms = 5000 })
  end,
})

