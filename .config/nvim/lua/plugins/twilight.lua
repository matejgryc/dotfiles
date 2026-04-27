require("twilight").setup({
  dimming = {
    alpha = 0.25,
  },
  context = 15,
  treesitter = true,
  expand = {
    "function",
    "method",
    "table",
    "if_statement",
  },
})
