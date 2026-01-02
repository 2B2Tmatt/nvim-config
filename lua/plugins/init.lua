return {
  {
    "stevearc/conform.nvim",
    -- event = "BufWritePre", -- uncomment for format on save
    opts = require "configs.conform",
  },

  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

{
  "vyfor/cord.nvim",
  event = "VeryLazy",
  build = function()
    vim.fn.system({ "bash", "-lc", "./build" })
  end,
  opts = {
    user_cmds = true,
    timer = { enable = true, reset_on_change = false },
    editor = { client = "neovim", tooltip = "Neovim" },
    display = { show_repository = true, show_cursor_position = false },
  },
},


  -- test new blink
  -- { import = "nvchad.blink.lazyspec" },

  -- {
  --   "nvim-treesitter/nvim-treesitter",
  --   opts = {
  --     ensure_installed = { "vim", "lua", "vimdoc", "html", "css" },
  --   },
  -- },
}

