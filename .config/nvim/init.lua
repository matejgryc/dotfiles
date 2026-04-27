require("options")
require("mappings")
require("plugins")
require("autocommands")
require("commands")



vim.keymap.set("n", "<leader>lf", vim.lsp.buf.format, { desc = "Format the buffer", silent = true } )
vim.keymap.set("n", "<leader>f", ":Pick files<CR>", { desc = "Pick files", silent = true } )
vim.keymap.set("n", "<leader>h", ":Pick help<CR>", { desc = "Pick help", silent = true } )
vim.keymap.set("n", "<leader>e", ":Oil<CR>", { desc = "Open directory in Oil", silent = true } )
vim.keymap.set("n", "<leader>vp", ":Pack<CR>", { silent = true, desc = "Open vim.pack UI" })
