-- COLORSCHEMES AND VISUALS
vim.opt.termguicolors = true -- enable 24-bit RGB colors in the UI

-- LINE NUMBERS
vim.opt.number = true -- show absolute line numbers
vim.opt.relativenumber = true -- keep relative line numbers disabled
vim.opt.cursorline = true -- highlight the current line
vim.opt.wrap = true -- wrap long lines at the window edge
vim.opt.scrolloff = 3 -- keep 3 lines of context around the cursor

-- TABS
vim.opt.tabstop = 2 -- display a tab character as 2 spaces
vim.opt.shiftwidth = 2 -- use 2 spaces for each indent level
vim.opt.expandtab = true -- insert spaces instead of literal tabs
vim.opt.smartindent = true -- auto-indent new lines intelligently

-- SEARCHING
vim.opt.ignorecase = true -- ignore case in searches by default
vim.opt.smartcase = true -- make searches case-sensitive if uppercase is used
vim.opt.hlsearch = true -- highlight all search matches
vim.opt.incsearch = true -- show matches while typing the search
-- vim.o.inccommand = "true"

-- Bottom line
vim.opt.signcolumn = "yes:2" -- always reserve space for signs
-- vim.opt.colorcolumn = "100" -- draw a guide at column 100
vim.opt.showmatch = true -- briefly jump to matching brackets
-- vim.opt.cmdheight = 1 -- don't show the command window when not in use
vim.opt.ruler = false
vim.opt.statusline = table.concat({ " %t", "%=", "%p%% ", })
vim.opt.laststatus = 3
vim.opt.completeopt = "menuone,noselect,noinsert,popup" -- control completion menu behavior
vim.opt.autocomplete = false
vim.opt.showmode = false -- don't display the current mode in the command line
vim.opt.pumheight = 20 -- limit popup menu height to 10 items
vim.opt.pumblend = 0 -- slightly blend the popup menu background
vim.opt.winblend = 10 -- slightly blend floating window backgrounds
vim.opt.conceallevel = 0 -- disable text concealment in buffers
vim.opt.concealcursor = "" -- never conceal text under the cursor
-- vim.opt.synmaxcol = 300
vim.opt.fillchars = { eob = " " } -- hide end-of-buffer tildes

-- BACKUPS AND UNDODIR
-- local undodir  = vim.fn.expand("~/.vim/undodir")
-- if vim.fn.isdirectory(undodir) == 0 then
--   vim.fn.mkdir(undodir, "p")
-- end
--
-- vim.opt.backup = false
-- vim.opt.writebackup = false
-- vim.opt.swapfile = false
-- vim.opt.undofile = true
-- vim.opt.undodir = undodir
-- vim.opt.updatetime = 300
-- vim.opt.timeoutlen = 300
-- vim.opt.ttimeoutlen = 0
-- vim.opt.autoread = true
-- vim.opt.autowrite = false

-- FOLDING
vim.opt.foldmethod = "expr" -- compute folds from an expression
--vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldlevel = 99 -- start with folds mostly open

-- SPLITS
vim.opt.splitbelow = true -- open horizontal splits below the current window
vim.opt.splitright = true -- open vertical splits to the right

-- OTHERS
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' } -- define symbols for invisible whitespace
vim.opt.wildmenu = true -- show a command-line completion menu
vim.opt.wildmode = "longest:full,full" -- expand command-line matches progressively
vim.opt.diffopt:append("linematch:60") -- align similar lines in diffs for context
vim.o.winborder = "rounded" -- use rounded borders for floating windows
-- vim.opt.swapfile = false
-- vim.opt.redrawtime = 10000
-- vim.opt.maxmempattern = 20000
-- vim.o.confirm = true

vim.opt.hidden = true -- allow switching buffers with unsaved changes
vim.opt.errorbells = false -- disable error bell sounds and flashes
vim.opt.backspace = "indent,eol,start" -- let backspace cross indent, line end, and insert start
vim.opt.autochdir = false -- keep the working directory fixed
vim.opt.iskeyword:append("-") -- treat hyphenated words as a single word
vim.opt.path:append("**") -- search subdirectories when using file commands
vim.opt.selection = "inclusive" -- include the end character in selections
vim.opt.mouse = "a" -- enable mouse support in all modes
vim.opt.clipboard:append("unnamedplus") -- share the clipboard with the system
vim.opt.modifiable = true -- allow editing buffer contents
vim.opt.encoding = "UTF-8" -- use UTF-8 as the default encoding

vim.diagnostic.config({
  virtual_text = true,
  virtual_lines = false,
  signs = true,
  underline = true,
  update_in_insert = true,
})
