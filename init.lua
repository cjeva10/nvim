vim.loader.enable()

-- load options and keymaps before plugins
require("core.options")
require("core.keymaps")
require("core.plugins")
require("core.autocommands")
require("lsp")
