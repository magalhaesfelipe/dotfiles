local map = vim.keymap.set

-- Leave insert mode
map("i", "jk", "<Esc>")

-- File actions
map("n", "<leader>w", "<cmd>w<CR>", { desc = "SAVE FILE" })
map({ "n", "i", "x" }, "<C-s>", "<cmd>w<CR><Esc>", { desc = "SAVE FILE" })

-- Quit neovim
map("n", "<leader>q", "<cmd>q<CR>", { desc = "QUIT" })

-- Clear search highlight
map("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- Window navigation
map("n", "<C-h>", "<C-w>h")
map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")
map("n", "<C-l>", "<C-w>l")

-- Move selected lines
map("v", "J", ":m '>+1<CR>gv=gv")
map("v", "K", ":m '<-2<CR>gv=gv")

-- Editing helpers
map("n", "<C-a>", "ggVG", { desc = "SELECT ALL" })
map("v", "<C-c>", "y", { desc = "COPY SELECTION" })
map("n", "<C-x>", "dd", { desc = "CUT LINE" })
map("x", "<C-x>", "d", { desc = "CUT SELECTION" })

-- Config
map("n", "<C-BS>", "<cmd>e $MYVIMRC<CR>", { desc = "EDIT CONFIG" })

-- Layout / terminal
map("n", "<leader>m", "<cmd>NoNeckPain<CR>", { desc = "TOGGLE NO-NECK-PAIN LAYOUT" })
map("n", "<leader>t", '<cmd>botright split | resize 12 | terminal "C:/Program Files/Git/bin/bash.exe" -i<CR>',
  { desc = "OPEN SPLIT TERMINAL" })

-- Move current line up/down in Normal mode
map("n", "<A-k>", ":m .-2<CR>==", { silent = true })
map("n", "<A-j>", ":m .+1<CR>==", { silent = true })

-- Move selected block up/down in Visual mode
map("v", "<A-k>", ":m '<-2<CR>gv=gv", { silent = true })
map("v", "<A-j>", ":m '>+1<CR>gv=gv", { silent = true })

-- Toggle terminal
map({"n", "t"}, "00", "<cmd>1ToggleTerm<CR>", { desc = "Toggle terminal", silent = true })
map({"n", "t"}, "99", "<cmd>2ToggleTerm<CR>", { desc = "Toggle terminal", silent = true })
-- map({ "n", "t" }, [[<C-\>]], "<cmd>ToggleTerm<CR>", { desc = "TOGGLE TERMINAL", silent = true })
-- map({"n", "t"}, "<space>tt", "<cmd>ToggleTerm<CR>", { desc = "TOGGLE TERMINAL", silent = true})
-- map({"n", "t"}, "00", "<cmd>ToggleTerm<CR>", { desc = "TOGGLE TERMINAL", silent = true })
-- map("t", "<Esc>", "<cmd>ToggleTerm<CR>", { desc = "Toggle terminal", silent = true })

-- Toggle the floating box with diagnostic, showing errors, warnings etc. _0 pretty useful
map("n", "<leader>d", vim.diagnostic.open_float, { desc = "Line diagnostics" })
map("n", "[d", function() vim.diagnostic.jump({ count = -1 }) end)
map("n", "]d", function() vim.diagnostic.jump({ count = 1 }) end)

-- Oil vim - File explorer
map("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })

-- Nvim-tree - File explorer
map("n", "<leader>e", "<cmd>NvimTreeToggle<CR>", { desc = "TOGGLE FILE TREE" })

-- Git signs previews
map("n", "<leader>hp", "<cmd>Gitsigns preview_hunk<cr>", { desc = "Preview hunk" })
map("n", "<leader>hi", "<cmd>Gitsigns preview_hunk_inline<cr>", { desc = "Preview hunk inline" })
map("n", "<leader>td", "<cmd>Gitsigns toggle_deleted<cr>", { desc = "Toggle deleted lines" })
map("n", "<leader>hd", "<cmd>Gitsigns diffthis<cr>", { desc = "Diff this" })

-- Git signs undo
map("n", "<leader>hr", "<cmd>Gitsigns reset_hunk<cr>", { desc = "Reset hunk" })
map("v", "<leader>hr", ":Gitsigns reset_hunk<cr>", { desc = "Reset selected lines" })

-- Global string search (content), not file names
map("n", "<leader>fg", function() require("fff").live_grep() end, { desc = "LIVE GREP" })

-- Search the word under cursor
map("n", "<leader>fw", function()
  require("fff").live_grep({ query = vim.fn.expand("<cword>") })
end, { desc = "GREP WORD UNDER CURSOR" })

--- <leader>r: replace the word under the cursor, confirming each match
--   \<  \>        whole word only
--   <C-r><C-w>    inserts the word under the cursor
--   //            type the new word between the slashes
--   g             all matches per line
--   c             confirm each: y = replace, n = skip, a = all remaining, q = quit
map('n', '<leader>r', [[:%s/\<<C-r><C-w>\>//gc<Left><Left><Left>]],
  { desc = 'Replace word under cursor (confirm each: y/n/a/q)' }
)
