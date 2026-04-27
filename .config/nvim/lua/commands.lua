vim.api.nvim_create_user_command("ToggleTabline", function()
  require("util").toggle_tabline()
end, { desc = "Toggle tabline visibility" })
