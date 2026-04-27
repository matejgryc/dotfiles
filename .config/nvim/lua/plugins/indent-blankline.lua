require("ibl").setup()

vim.keymap.set("n", "<leader>ta", ":IBLToggle<CR>", { desc = "Toggle indentation blanklines", silent = true })
