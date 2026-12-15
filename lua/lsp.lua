local servers = {
    "clangd",
    "forge_lsp",
    "gopls",
    "jsonls",
    "lua_ls",
    "basedpyright",
    "ruff",
    "rust_analyzer",
    "ts_ls",
}

vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("lsp_keymaps", { clear = true }),
    callback = function(ev)
        local map = vim.keymap.set
        local tb = require("telescope.builtin")

        map("n", "gd", vim.lsp.buf.definition, { buffer = ev.buf, desc = "Goto Definition" })
        map("n", "grr", tb.lsp_references, { buffer = ev.buf, desc = "Goto References" })
        map("n", "gD", vim.lsp.buf.declaration, { buffer = ev.buf, desc = "Goto Declaration" })

        map({ "n", "x" }, "<leader>a", vim.lsp.buf.code_action, { buffer = ev.buf, desc = "Code Action" })
        map("n", "<leader>r", vim.lsp.buf.rename, { buffer = ev.buf, desc = "Rename symbol" })
        map("n", "<leader>o", vim.diagnostic.open_float, { buffer = ev.buf, desc = "Open diagnostic" })
        map("n", "<leader>ld", vim.diagnostic.setloclist, { buffer = ev.buf, desc = "Document Diagnostics" })
        map("n", "<leader>lf", vim.lsp.buf.format, { buffer = ev.buf, desc = "Format" })
    end,
})

vim.lsp.enable(servers)
