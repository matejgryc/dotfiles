require("cmdpalette").setup({
  win = {
    height = 0.5,
    width = 0.8,
    max_width = 120,
    border = "rounded",
    row_off = -2,
    title = " Command line ",
    title_pos = "center",
  },
  sign = {
    text = "λ",
  },
  buf = {
    filetype = "vim",
    syntax = "vim",
  },
  delete_confirm = true,
  show_title = true,
})

vim.keymap.set("n", ":", "<Plug>(cmdpalette)")
vim.keymap.set("n", ";", "<Plug>(cmdpalette)")
