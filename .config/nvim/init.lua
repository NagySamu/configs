AltZ = false
local expand = function ()
   if not AltZ then
         vim.opt_local.wrap = true
        vim.opt_local.linebreak = true
        vim.opt_local.breakindent = true
        vim.keymap.set("n", "j", "gj", { buffer = true })
        vim.keymap.set("n", "k", "gk", { buffer = true })
        AltZ = true
    else
        vim.opt_local.wrap = false
        vim.keymap.del("n", "j", { buffer = true })
        vim.keymap.del("n", "k", { buffer = true })
        AltZ = false
    end
end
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
vim.opt.autowrite = true
vim.opt.scrolloff = 4
vim.opt.updatetime = 500
vim.opt.clipboard = "unnamedplus"

vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.keymap.set("n", "<leader>s", "<cmd>w<CR><cmd>q<CR>")
vim.keymap.set("n", "<leader>w", "<cmd>w<CR>")
vim.keymap.set("n", "<leader>q", "<cmd>q!<CR>")
vim.keymap.set("n", "<leader><leader>", "<cmd>!python3 %<CR>")
vim.keymap.set("n", "<leader>e", "<cmd>Oil<CR>")
vim.keymap.set("n", "n", "nzz")
vim.keymap.set("n", "N", "Nzz")
vim.keymap.set("n", "dD", "gg0dGi")
vim.keymap.set("n", "<M-k>", "yykp")
vim.keymap.set("n", "<M-j>", "yyp")
vim.keymap.set("n", "<C-k>", "<C-y>")
vim.keymap.set("n", "<C-j>", "<C-e>")
vim.keymap.set("n", "<C-l>", "<C-w>l")
vim.keymap.set("n", "<C-h>", "<C-w>h")
vim.keymap.set("n", "<M-z>", expand)

vim.keymap.set("i", "jk", "<esc>l")
vim.keymap.set("i", "<M-j>", "<esc>yyp<S-a>")
vim.keymap.set("i", "<M-k>", "<esc>yykp<S-a>")
vim.keymap.set("i", "<C-p>", "<esc>pa")
vim.keymap.set("i", "<C-h>", "<esc>i")
vim.keymap.set("i", "<C-j>", "<esc>ja")
vim.keymap.set("i", "<C-k>", "<esc>ka")
vim.keymap.set("i", "<C-l>", "<esc>la")
vim.keymap.set("i", "<C-m>", "<esc><S-a>;")

require("samu.lazy_init")

vim.cmd.colorscheme("vscode")

vim.api.nvim_set_hl(0, "CursorLine", {
  bg = "#274266",
})
vim.api.nvim_set_hl(0, "CursorLineNr", {
  bold = true,
  italic = true,
  fg = "#95cefc",
})

require('lualine').setup({
    -- options = {
    --     theme = "dracula",
    -- },
})

require('nvim-treesitter').install { 'python', 'lua', 'json', 'html', 'vimdoc', 'query', 'markdown', 'c', 'cpp' }
vim.api.nvim_create_autocmd('FileType', {
  pattern = { '<filetype>' },
  callback = function() vim.treesitter.start() end,
})

vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"

vim.opt.foldlevel= 99
vim.opt.foldlevelstart = 99

vim.lsp.enable('lua_ls')
vim.lsp.enable("pyright")
vim.lsp.enable("clangd")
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
vim.lsp.config("clangd", {
    cmd = {
        "clangd",
        "--background-index",
        "--clang-tidy",
        "--completion-style=detailed",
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

require("oil").setup(
    {
        view_options = {
            show_hidden = true,
        },
        -- keymaps = {
        --     ["<CR>"] = {
        --         callback = function ()
        --             local actions = require("oil.actions")
        --             vim.cmd("wincmd o")
        --             actions.select.callback()
        --             vim.cmd("leftabove vsplit")
        --             -- vim.cmd("vertical resize 30")
        --             -- vim.cmd("Oil")
        --             -- vim.cmd("wincmd l")
        --        end,
        --     },
        -- },
    }
)

require("noice").setup({
    messages = {
        enabled = false,
    },
})
