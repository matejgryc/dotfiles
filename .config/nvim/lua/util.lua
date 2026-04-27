local M = {}

function M.toggle_tabline()
  local current = vim.opt.showtabline:get()
  vim.opt.showtabline = current == 2 and 0 or 2
end

return M
