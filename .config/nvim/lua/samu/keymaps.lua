local fn = require("samu.functions")

vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.keymap.set("n", "<leader>s", "<cmd>w<CR><cmd>q<CR>")
vim.keymap.set("n", "<leader>w", "<cmd>w<CR>")
vim.keymap.set("n", "<leader>q", "<cmd>q!<CR>")
vim.keymap.set("n", "<leader>e", fn.toggle_oil)
vim.keymap.set("n", "<leader>t", fn.toggle_terminal)
vim.keymap.set("n", "n", "nzz")
vim.keymap.set("n", "N", "Nzz")
vim.keymap.set("n", "dD", "gg0dGi")
vim.keymap.set("n", "<M-k>", "yykp")
vim.keymap.set("n", "<M-j>", "yyp")
vim.keymap.set("n", "<leader>h", "<cmd>wincmd h<CR>")
vim.keymap.set("n", "<leader>j", "<cmd>wincmd j<CR>")
vim.keymap.set("n", "<leader>k", "<cmd>wincmd k<CR>")
vim.keymap.set("n", "<leader>l", "<cmd>wincmd l<CR>")
vim.keymap.set("n", "<C-j>", "<C-e>")
vim.keymap.set("n", "<C-k>", "<C-y>")
vim.keymap.set("n", "<M-z>", fn.expand)
vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action)

vim.keymap.set("t", "jk", [[<C-\><C-n>]])

vim.keymap.set("i", "jk", "<esc>l")
vim.keymap.set("i", "<M-j>", "<esc>yyp<S-a>")
vim.keymap.set("i", "<M-k>", "<esc>yykp<S-a>")
vim.keymap.set("i", "<C-h>", "<Left>")
vim.keymap.set("i", "<C-j>", "<Down>")
vim.keymap.set("i", "<C-k>", "<Up>")
vim.keymap.set("i", "-y", "->")
vim.keymap.set("i", "<C-l>", "<Right>")
