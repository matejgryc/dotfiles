require("bufferline").setup({
  options = {
    offsets = {
      {
        filetype = "NvimTree",
        text = "File Explorer",
        highlight = "Directory",
        separator = true,
      }
    },
    always_show_bufferline = false,
    auto_toggle_buferline = false,
  }
})

vim.keymap.set("n", "<leader>x", ":bd<CR>", { desc = "Close buffer", silent = true })
vim.keymap.set("n", "<leader>tb", function()
  require("util").toggle_tabline()
end, { desc = "Toggle tabline", silent = true })
