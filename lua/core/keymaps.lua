--   Modes
--   normal_mode = "n",
--   insert_mode = "i",
--   visual_mode = "x",
--   term_mode = "t",
--   command_mode = "c",

local map = vim.keymap.set

vim.g.mapleader = " "

-- open terminal in current window
map("n", "<leader>t", "<cmd>term<CR>")
map("t", "<esc>", "<C-\\><C-n>")

-- helix-like g motions
map("n", "gh", "0")
map("n", "gs", "^")
map("n", "gl", "$")
map("n", "ge", "G")

-- Redo
map("n", "U", "<C-r>")

-- Visual --
-- Stay in indent mode when moving indents
map("x", "<", "<gv")
map("x", ">", ">gv")

map("n", "<", "<<")
map("n", ">", ">>")

-- Comment (remap because gcc and gc are themselves maps)
map("n", "<leader>c", "gcc", { remap = true })
map("x", "<leader>c", "gc", { remap = true })

-- edit todos file
map("n", "<leader>x", "<cmd>e ~/todos.md<CR>")
