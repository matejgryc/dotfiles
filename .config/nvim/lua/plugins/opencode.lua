vim.g.opencode_opts = {}

vim.o.autoread = true

local opencode = require("opencode")
local map = vim.keymap.set

vim.api.nvim_create_autocmd("TermOpen", {
  pattern = "term://*",
  callback = function(event)
    local name = vim.api.nvim_buf_get_name(event.buf)
    if not name:match("opencode") then
      return
    end

    map("t", "<leader><Esc>", [[<C-\><C-n>]], { buffer = event.buf, silent = true, desc = "Terminal normal mode" })
  end,
})

map({ "n", "x" }, "<leader>oa", function() opencode.ask("@this: ", { submit = true }) end, { desc = "Ask opencode" })
map({ "n", "x" }, "<leader>os", function() opencode.select() end, { desc = "Opencode select" })
map("n", "<leader>ot", function() opencode.toggle() end, { desc = "Toggle opencode" })
map({ "n", "x" }, "<leader>or", function() return opencode.operator("@this ") end, { desc = "Send range to opencode", expr = true })
map("n", "<leader>ol", function() return opencode.operator("@this ") .. "_" end, { desc = "Send line to opencode", expr = true })
