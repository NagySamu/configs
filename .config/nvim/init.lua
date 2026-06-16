vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.termguicolors = true
vim.opt.numberwidth = 4
vim.opt.signcolumn = "yes"
vim.opt.cursorline = true
vim.opt.mouse = "a"
vim.opt.expandtab = true
vim.opt.smarttab = true
vim.opt.autoindent = true
vim.opt.wrap = false
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.showcmd = true
vim.opt.showmode = true
vim.opt.clipboard = "unnamedplus"
vim.opt.autowrite = true
vim.opt.scrolloff = 4
vim.opt.updatetime = 500

vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.keymap.set("n", "<leader>s", "<cmd>w<CR><cmd>q<CR>")
vim.keymap.set("n", "<leader>w", "<cmd>w<CR>")
vim.keymap.set("n", "<leader>q", "<cmd>q!<CR>")
vim.keymap.set("i", "jk", "<esc>")
vim.keymap.set("v", "jk", "<esc>")
vim.keymap.set("n", "<leader>e", "<cmd>Explore<CR>")
vim.keymap.set("n", "<leader><leader>", "<cmd>!python3 %<CR>")
vim.keymap.set("n", "n", "nzz")
vim.keymap.set("n", "N", "Nzz")

require("samu.lazy_init")

vim.cmd.colorscheme("vscode")

require('nvim-treesitter').install { 'python', 'lua', 'json', 'html', 'vimdoc', 'query', 'markdown' }
vim.api.nvim_create_autocmd('FileType', {
  pattern = { '<filetype>' },
  callback = function() vim.treesitter.start() end,
})

vim.lsp.enable('lua_ls')
vim.lsp.enable("pyright")
vim.lsp.config("pyright", {
    settings = {
        python = {
            analysis = {
                inlayHints = {
                    variableTypes = false,
                    functionReturnTypes = false,
                    callArgumentNames = false,
                },
            },
        },
    },
})
vim.api.nvim_create_autocmd("CursorHold", {
  callback = function()
    local bufnr = 0
    local line = vim.api.nvim_win_get_cursor(0)[1] - 1
    local col = vim.api.nvim_win_get_cursor(0)[2]

    local diagnostics = vim.diagnostic.get(bufnr, {
      lnum = line,
    })

    for _, d in ipairs(diagnostics) do
      if col >= d.col and col <= d.end_col then
        vim.diagnostic.open_float(bufnr, {
          focusable = false,
          border = "rounded",
          scope = "cursor",
        })
        return
      end
    end
  end,
})
