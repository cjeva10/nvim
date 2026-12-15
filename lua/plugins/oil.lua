vim.pack.add({
    { src = "https://github.com/nvim-tree/nvim-web-devicons" },
    { src = "https://github.com/stevearc/oil.nvim" },
})

local oil = require("oil")

oil.setup({
    view_options = {
        show_hidden = true,
    },
})

local oil_toggle = function()
    if vim.bo.filetype == "oil" then
        oil.close()
    else
        oil.open()
    end
end

vim.keymap.set({ "n", "x" }, "<leader>e", oil_toggle, { desc = "Open parent directory" })
