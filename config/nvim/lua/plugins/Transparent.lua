return {
  {
    "xiyaowong/transparent.nvim",
    lazy = false,
    config = function()
      require("transparent").setup({
        extra_groups = {
          "NormalFloat",
          "NvimTreeNormal",
          "TelescopeNormal",
          "FloatBorder",
        },
        exclude_groups = {}, -- don't include StatusLine or WinBar if you want them opaque
      })
    end,
  },
}
