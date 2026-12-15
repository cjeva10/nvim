local options = {
    clipboard = "unnamedplus",               -- allows neovim to access the system clipboard
    hlsearch = false,                        -- highlight all matches on previous search pattern
    ignorecase = true,                       -- ignore case in search patterns
    mouse = "",                              -- disable the mouse
    smartcase = true,                        -- smart case
    splitbelow = true,                       -- force all horizontal splits to go below current window
    splitright = true,                       -- force all vertical splits to go to the right of current window
    swapfile = false,                        -- creates a swapfile
    undofile = true,                         -- enable persistent undo
    writebackup = false,                     -- if a file is being edited by another program (or was written to file while editing with another program), it is not allowed to be edited
    expandtab = true,                        -- convert tabs to spaces
    shiftwidth = 4,                          -- the number of spaces inserted for each indentation
    tabstop = 4,                             -- insert 4 spaces for a tab
    -- customize cursor shape and style
    guicursor="n-v-c:block,i-ci-ve:block,r-cr:hor20,o:hor50,sm:block",
    number = true,                           -- set numbered lines
    relativenumber = true,                   -- set relative numbered lines
    colorcolumn = "88",                      -- draw vertical line at 88 characters
    signcolumn = "yes",                      -- always show the sign column, otherwise it would shift the text each time
    wrap = false,                            -- display lines as one long line
    scrolloff = 8,                           -- minimal number of screen lines to keep above and below the cursor
    sidescrolloff = 8,                       -- minimal number of screen columns either side of cursor if wrap is `false`
}

for k, v in pairs(options) do
    vim.opt[k] = v
end

vim.opt.iskeyword:append "-"                           -- hyphenated words recognized by searches
