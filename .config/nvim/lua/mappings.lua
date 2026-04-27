-- KEYMAPS
local map = vim.keymap.set

vim.g.mapleader = " "
vim.g.maplocalleader = " "
map({ "n", "v", "x" }, ";", ":")
map("n", "n", "nzzzv", { desc = "Next search result (centered) " })
map("n", "N", "Nzzzv", { desc = "Previous search result (centered) " })
map("n", "<C-d>", "<C-d>zz", { desc = "Half page down (centered)" })
map("n", "<C-u>", "<C-u>zz", { desc = "Half page up (centered)" })

map("n", "<Tab>", ":bnext<CR>", { desc = "Next buffer", silent = true })
map("n", "<S-Tab>", ":bprevious<CR>", { desc = "Previous buffer", silent = true })

-- Remap autocompletion
map("i", "<C-Space>", "<C-x><C-o>", { noremap = true, silent = true, desc = "Manual LSP completion" })

map("n", "<C-h>", "<C-w>h", { desc = "Move to the left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Move to the bottom window" })
map("n", "<C-k>", "<C-w>k", { desc = "Move to the uppper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Move to the right window" })
map("n", "<C-q>", "<C-w>q", { desc = "Kill window" })

-- map("n", "<C-H>", ":vertical resize -2<CR>", { desc = "Resize window 2 points to the left", silent = true })
-- map("n", "<C-J>", ":resize -2<CR>", { desc = "Resize window 2 points down", silent = true })
-- map("n", "<C-K>", ":resize +2<CR>", { desc = "Resize window 2 points up", silent = true })
-- map("n", "<C-L>", ":vertical resize +2<CR>", { desc = "Resize window 2 points to the right", silent = true })

map("n", "<M-J>", ":m .+1<CR>==", { desc = "Move line down" })
map("n", "<M-K>", ":m .-2<CR>==", { desc = "Move up up" })
map("v", "<M-J>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("v", "<M-K>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Emacs style keybindings
map("i", "<C-e>", "<C-o>A") -- move to the end of the line
map("i", "<C-a>", "<C-o>^") -- move to the start of the line 
map("i", "<C-f>", "<C-o>l") -- move one character forward
map("i", "<C-b>", "<C-o>h") -- move one character backward
-- map("i", "<C-n>", "<C-o>j")
-- map("i", "<C-p>", "<C-o>k")
map("i", "<M-f>", "<C-o>W") -- move forward one word
map("i", "<M-b>", "<C-o>B") -- move backward one word
map("i", "<C-w>", "<C-o>db") -- kill up to previous word
map("i", "<M-d>", "<C-o>dw") -- kill up to next word
map("i", "<C-k>", "<C-o>d$") -- kill to the end of the line
map("i", "<C-u>", "<C-o>d0") -- kill to the start of the line
map("i", "<C-d>", "<C-o>dl") -- kill next character
map("i", "<C-h>", "<Esc>xi") -- kill previous characater

-- Helix start/end of line keybindings
map({"n", "v"}, "gh", "^")
map({"n", "v"}, "gl", "$")

-- Swap ^ with 0
map({"n", "v"}, "0", "^")
map({"n", "v"}, "^", "0")

map("v", "<", "<gv", { desc = "Indent left and reselect" })
map("v", ">", ">gv", { desc = "Indent right and reselect" })

map("n", "J", "mzJ`z", { desc = "Join lines and keep cursor position" })

map("n", "<leader>pa", function()
 local path = vim.fn.expand("%:p")
  vim.fn.setreg("+", path)
  print("file:", path)
end, { desc = "Copy full file path" })

map("n", "<leader>d", function()
  vim.diagnostic.enable(not vim.diagnostic.is_enabled())
end, { desc = "Toggle diagnostics" })

map("n", "<Esc>", ":nohlsearch<CR><Esc>", { silent = true })

map("n", "<leader>b", ":IBLToggle<CR>", { desc = "Toggle indent helpers", silent = true })
