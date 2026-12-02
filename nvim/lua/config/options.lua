local o = vim.opt

-- Line numbers
o.number = true
o.relativenumber = true

-- Indentation
o.expandtab = true
o.shiftwidth = 2
o.tabstop = 2
o.smartindent = true

-- Search
o.ignorecase = true
o.smartcase = true
o.hlsearch = true

-- UI
o.termguicolors = true
o.cursorline = true
o.signcolumn = "yes"
o.scrolloff = 8
o.wrap = true
o.linebreak = true

-- Behavior
o.clipboard = "unnamedplus"
o.undofile = true
o.updatetime = 250
o.splitright = true
o.splitbelow = true
o.synmaxcol = 300 -- Prevents syntax scan freeze on long lines (common in TSX)

o.showcmd = true
o.showcmdloc = "last"

-- Disable swapfile but keep undofile
o.swapfile = false
o.undofile = true
