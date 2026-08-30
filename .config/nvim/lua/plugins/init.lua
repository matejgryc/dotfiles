-- PLUGINS

vim.pack.add({
  {src = "https://github.com/nyoom-engineering/oxocarbon.nvim"},
  {src = "https://github.com/neovim/nvim-lspconfig"},
  {src = "https://github.com/echasnovski/mini.pick"},
  {src = "https://github.com/chomosuke/typst-preview.nvim"},
  {src = "https://github.com/stevearc/oil.nvim"},
  {src = "https://github.com/nvim-treesitter/nvim-treesitter"},
  {src = "https://github.com/mason-org/mason.nvim"},
  {src = "https://github.com/mason-org/mason-lspconfig.nvim"},
  {src = "https://github.com/folke/which-key.nvim"},
  {src = "https://github.com/lewis6991/gitsigns.nvim"},
  {src = "https://github.com/nvim-tree/nvim-tree.lua"},
  {src = "https://github.com/lukas-reineke/indent-blankline.nvim"},
  {src = "https://github.com/nickjvandyke/opencode.nvim"},
  {src = "https://github.com/akinsho/bufferline.nvim"},
  {src = "https://github.com/hrsh7th/nvim-cmp"},
  {src = "https://github.com/hrsh7th/cmp-nvim-lsp"},
  {src = "https://github.com/hrsh7th/cmp-buffer"},
  {src = "https://github.com/hrsh7th/cmp-path"},
  {src = "https://github.com/L3MON4D3/LuaSnip"},
  {src = "https://github.com/saadparwaiz1/cmp_luasnip"},
  {src = "https://github.com/hrsh7th/cmp-nvim-lsp-signature-help"},
  {src = "https://github.com/rachartier/tiny-cmdline.nvim"},
  {src = "https://github.com/karb94/neoscroll.nvim"},
  {src = "https://github.com/sphamba/smear-cursor.nvim"},
  {src = "https://codeberg.org/andyg/leap.nvim"},
  {src = "https://github.com/folke/zen-mode.nvim"},
  {src = "https://github.com/folke/twilight.nvim"},
  {src = "https://github.com/hachy/cmdpalette.nvim"},
  {src = "https://github.com/forest-nvim/maple.nvim"},
  {src = "https://github.com/chomosuke/typst-preview.nvim"},
  {src = "https://github.com/saghen/blink.cmp", version = "v1.10.0"},
})

local function setup(module)
  local ok, err = pcall(require, module)
  if not ok then
    vim.notify("Failed to load " .. module .. ": " .. err, vim.log.levels.ERROR)
  end
end

-- vim.cmd.colorscheme("oxocarbon")
setup("plugins.gitsigns")
setup("plugins.indent-blankline")
setup("plugins.lspconfig")
setup("plugins.mason")
-- setup("plugins.mini.pick")
setup("plugins.nvim-tree")
setup("plugins.nvim-treesitter")
setup("plugins.oil")
setup("plugins.which-key")
-- setup("plugins.opencode")
setup("plugins.bufferline")
-- setup("plugins.cmp")
require("plugins.packs")
setup("plugins.tiny-cmdline")
require("plugins.neoscroll")
setup("plugins.smear-cursor")
setup("plugins.leap")
-- setup("plugins.zen-mode")
-- setup("plugins.twilight")
-- setup("plugins.cmdpalette")
-- setup("plugins.maple")
setup("plugins.typst-preview")
setup("plugins.blink-cmp")
