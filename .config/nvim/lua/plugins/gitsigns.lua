vim.diagnostic.config({
  signs = { priority = 5 },
})

require("gitsigns").setup({
  sign_priority = 30,
})
