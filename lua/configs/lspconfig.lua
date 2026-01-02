-- NvChad defaults (keymaps/capabilities)
require("nvchad.configs.lspconfig").defaults()

local nvc = require("nvchad.configs.lspconfig")

-- New Nvim 0.11+ API: define server configs
vim.lsp.config("gopls", {
  on_attach = nvc.on_attach,
  on_init = nvc.on_init,
  capabilities = nvc.capabilities,
})

vim.lsp.config("pyright", {
  on_attach = nvc.on_attach,
  on_init = nvc.on_init,
  capabilities = nvc.capabilities,
  settings = {
    python = {
      analysis = {
        typeCheckingMode = "basic",
        autoSearchPaths = true,
        useLibraryCodeForTypes = true,
      },
    },
  },
})

-- Enable the servers
vim.lsp.enable({ "gopls", "pyright", "html", "cssls" })

