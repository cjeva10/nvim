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

local on_attach = function(_, bufnr)
    local map = vim.keymap.set
    local tb = require("telescope.builtin")

    map("n", "gd", vim.lsp.buf.definition, { buffer = bufnr, desc = "Goto Definition" })
    map("n", "grr", tb.lsp_references, { buffer = bufnr, desc = "Goto References" })
    map("n", "gD", vim.lsp.buf.declaration, { buffer = bufnr, desc = "Goto Declaration" })

    map({ "n", "x" }, "<leader>a", vim.lsp.buf.code_action, { buffer = bufnr, desc = "Code Action" })
    map("n", "<leader>r", vim.lsp.buf.rename, { buffer = bufnr, desc = "Rename symbol" })
    map("n", "<leader>o", vim.diagnostic.open_float, { buffer = bufnr, desc = "Open diagnostic" })
    map("n", "<leader>ld", vim.diagnostic.setloclist, { buffer = bufnr, desc = "Document Diagnostics" })
    map("n", "<leader>lf", vim.lsp.buf.format, { buffer = bufnr, desc = "Format" })
end

local opts = {
    on_attach = on_attach,
}

for _, server in pairs(servers) do
    vim.lsp.config(server, opts)
    vim.lsp.enable(server)
end
