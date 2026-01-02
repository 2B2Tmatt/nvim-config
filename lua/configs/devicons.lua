require("nvim-web-devicons").setup({
  -- change by extension (simple + reliable)
  override_by_extension = {
    go = { icon = "󰟓", name = "Go" },
    lua = { icon = "", name = "Lua" },
    toml = { icon = "", name = "Toml" },
    mod = { icon = "󰏗", name = "GoMod" },
  },
  default = true,
})

