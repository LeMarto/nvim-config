-- Print the line number in front of each line
vim.o.number = true

-- Use relative line numbers, so that it is easier to jump with j, k. This will affect the 'number'
-- option above, see `:h number_relativenumber`
vim.o.relativenumber = true

-- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
vim.o.ignorecase = true
vim.o.smartcase = true

-- Highlight the line where the cursor is on
vim.o.cursorline = true

-- Minimal number of screen lines to keep above and below the cursor.
vim.o.scrolloff = 10

-- Show <tab> and trailing spaces
vim.o.list = true

-- if performing an operation that would fail due to unsaved changes in the buffer (like `:q`),
-- instead raise a dialog asking if you wish to save the current file(s) See `:help 'confirm'`
vim.o.confirm = true

-- Convert tabs to spaces
vim.o.expandtab = true

-- How many spaces are aplied when pressing Tab
vim.o.softtabstop = 4

-- How many spaces are shown per tab
vim.o.tabstop = 4

-- Amount to indent with > and <
vim.o.shiftwidth = 4

-- Keep indentation from previous line
vim.o.smarttab = true
vim.o.smartindent = true
vim.o.autoindent = true

-- Set up ripgrep to be used with grep
vim.o.grepprg = "rg --vimgrep --smart-case"
vim.o.grepformat = "%f:%l:%c:%m"
