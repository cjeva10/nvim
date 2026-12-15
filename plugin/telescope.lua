vim.pack.add({
    { src = "https://github.com/nvim-lua/plenary.nvim" },
    { src = "https://github.com/nvim-tree/nvim-web-devicons" },
    { src = "https://github.com/nvim-telescope/telescope-fzf-native.nvim" },
    { src = "https://github.com/nvim-telescope/telescope.nvim" },
})

local telescope = require("telescope")

telescope.setup({
    defaults = {
        prompt_prefix = "❯ ",
        selection_caret = "❯ ",
        path_display = { "truncate" },
        layout_config = {
            preview_width = 0.5,
        },
    },
})
telescope.load_extension("fzf")

local map = vim.keymap.set
local tb = require("telescope.builtin")

map("n", "<leader>/", tb.current_buffer_fuzzy_find, { desc = "Search current buffer" })
map("n", "<leader>b", tb.buffers, { desc = "Open buffers" })
map("n", "<leader>d", function() tb.diagnostics({ bufnr = 0 }) end, { desc = "Document Diagnostics" })
map("n", "<leader>D", tb.diagnostics, { desc = "Workspace Diagnostics" })
map("n", "<leader>f", tb.find_files, { desc = "Search files" })
map("n", "<leader>g", tb.live_grep, { desc = "Grep" })
map({ "n", "x" }, "<leader>w", tb.grep_string, { desc = "Find current word" })
