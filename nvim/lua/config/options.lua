
local opt = vim.opt

-- Zeilennummern
opt.number = true
opt.relativenumber = true

-- Einrückung
opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = 4
opt.expandtab = true
opt.smartindent = true

-- Editor
opt.mouse = "a"
opt.termguicolors = true
opt.cursorline = true
opt.scrolloff = 8
opt.signcolumn = "yes"

-- Suche
opt.ignorecase = true
opt.smartcase = true

-- Dateien
opt.swapfile = false
opt.undofile = true

-- System-Clipboard (macOS)
opt.clipboard = "unnamedplus"

-- Leader-Taste
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- C-Dateien erkennen
vim.filetype.add({
    extension = {
        h = "c",
    },
})

-- Syntax-Highlighting
vim.cmd("syntax enable")

