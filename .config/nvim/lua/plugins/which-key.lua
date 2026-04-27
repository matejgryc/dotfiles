local function hl(name)
  return vim.api.nvim_get_hl(0, { name = name, link = false })
end

local function tune_which_key_highlights()
  local normal = hl("NormalFloat")
  local border = hl("FloatBorder")
  local title = hl("FloatTitle")
  local comment = hl("Comment")
  local keyword = hl("Keyword")
  local identifier = hl("Identifier")
  local info = hl("DiagnosticInfo")

  vim.api.nvim_set_hl(0, "WhichKeyNormal", {
    fg = normal.fg,
    bg = normal.bg,
  })
  vim.api.nvim_set_hl(0, "WhichKeyBorder", {
    fg = info.fg or border.fg,
    bg = normal.bg,
  })
  vim.api.nvim_set_hl(0, "WhichKeyTitle", {
    fg = title.fg or info.fg or border.fg,
    bg = normal.bg,
    bold = true,
  })
  vim.api.nvim_set_hl(0, "WhichKeyGroup", {
    fg = keyword.fg,
    bg = normal.bg,
    bold = true,
  })
  vim.api.nvim_set_hl(0, "WhichKeyDesc", {
    fg = identifier.fg,
    bg = normal.bg,
  })
  vim.api.nvim_set_hl(0, "WhichKeySeparator", {
    fg = comment.fg,
    bg = normal.bg,
    italic = true,
  })
  vim.api.nvim_set_hl(0, "WhichKeyValue", {
    fg = comment.fg,
    bg = normal.bg,
    italic = true,
  })
end

require("which-key").setup({
  preset = "helix",
  plugins = {
    presets = {
      motions = false,
    },
  },
  win = {
    no_overlap = false,
    col = 0.95,
    row = 0.5,
    width = { min = 40, max = 80 },
    height = { min = 0.75, max = 0.9 },
    border = "rounded",
    title_pos = "center",
    title = "Keymaps",
    padding = { 0, 1 },
  },
  layout = {
    width = { min = 64, max = 64 },
    spacing = 1,
  },
})

tune_which_key_highlights()

vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("which-key-highlights", { clear = true }),
  callback = tune_which_key_highlights,
})
