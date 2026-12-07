-- Start a Neovim VGserver
local server = vim.v.servername
if server == "" then
    server = vim.fn.serverstart()
end
vim.env.NVIM_LISTEN_ADDRESS = server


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


local function get_editor_win()
    for _, win in ipairs(vim.api.nvim_list_wins()) do
        local buf = vim.api.nvim_win_get_buf(win)

        if vim.bo[buf].buftype == ""
            and vim.bo[buf].filetype ~= "oil" then
            return win
        end
    end
    return nil
end


local terminal_buf = nil
local function toggle_terminal()
    local editor = get_editor_win()
    if not editor then
        vim.notify("No editor window found")
        return
    end
    vim.g.editor_win = editor
    if terminal_buf and vim.api.nvim_buf_is_valid(terminal_buf) then
        local wins = vim.fn.win_findbuf(terminal_buf)
        if #wins > 0 then
            local current = vim.api.nvim_get_current_win()
            if current == wins[1] then
                vim.cmd("wincmd p")
            else
                vim.api.nvim_set_current_win(wins[1])
            end
            vim.cmd("startinsert")
            return
        end
    end
    vim.cmd("botright vertical split")
    vim.cmd("vertical resize 65")
    vim.wo.winfixwidth = true
    vim.cmd("terminal zsh -i")
    vim.cmd("startinsert")
    terminal_buf = vim.api.nvim_get_current_buf()
end

local function toggle_oil()
    for _, win in ipairs(vim.api.nvim_list_wins()) do
        local buf = vim.api.nvim_win_get_buf(win)
        if vim.bo[buf].filetype == "oil" then
            vim.api.nvim_set_current_win(win)
            return
        end
    end
    vim.cmd("topleft vertical split")
    vim.cmd("vertical resize 25")
    vim.wo.winfixwidth = true
    vim.cmd("Oil")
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
vim.keymap.set("n", "<leader>e", toggle_oil)
vim.keymap.set("n", "<leader>t", toggle_terminal)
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
vim.keymap.set("n", "<M-z>", expand)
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
        keymaps = {
            ["<CR>"] = function()
                local oil = require("oil")
                local entry = oil.get_cursor_entry()

                if not entry then
                    return
                end

                local path = vim.fs.joinpath(
                    oil.get_current_dir(),
                    entry.name
                )

                if entry.type == "directory" then
                    oil.open(path)
                else
                    vim.fn.OpenInEditor(path) -- Calls OpenInEditor()
                end
            end,
        }
    }
)

require("noice").setup({
    messages = {
        enabled = false,
    },
})


vim.cmd([[
function! OpenInEditor(path) abort
    let l:win = get(g:, 'editor_win', 0)
    let l:oil = 0
    let l:term = 0
    " Find the existing windows
    for l:w in getwininfo()
        let l:buf = winbufnr(l:w.winnr)
        let l:type = getbufvar(l:buf, '&buftype')
        let l:ft = getbufvar(l:buf, '&filetype')
        if l:ft ==# 'oil'
            let l:oil = l:w.winid
        elseif l:type ==# 'terminal'
            let l:term = l:w.winid
        endif
    endfor
    " Check whether the editor window still exists
    if l:win == 0 || win_id2win(l:win) == 0
        let l:win = 0
        " Look for an existing editor window
        for l:w in getwininfo()
            let l:buf = winbufnr(l:w.winnr)
            let l:type = getbufvar(l:buf, '&buftype')
            let l:ft = getbufvar(l:buf, '&filetype')
            if l:type ==# '' && l:ft !=# 'oil'
                let l:win = l:w.winid
                break
            endif
        endfor
    endif
    " Create an editor window if necessary
    if l:win == 0
        if l:oil != 0
            " Create editor immediately to the right of Oil
            call win_gotoid(l:oil)
            rightbelow vsplit
            let l:win = win_getid()
        elseif l:term != 0
            " Create editor immediately to the left of terminal
            call win_gotoid(l:term)
            leftabove vsplit
            let l:win = win_getid()
        else
            " No side windows exist
            vsplit
            let l:win = win_getid()
        endif
    endif
    " Remember the editor window
    let g:editor_win = l:win
    " Fix Oil's width
    if l:oil != 0 && win_id2win(l:oil) != 0
        call win_execute(l:oil, 'setlocal winfixwidth')
        call win_execute(l:oil, 'vertical resize 25')
    endif
    " Fix terminal's width
    if l:term != 0 && win_id2win(l:term) != 0
        call win_execute(l:term, 'setlocal winfixwidth')
        call win_execute(l:term, 'vertical resize 65')
    endif
    " Open the file in the editor
    call win_gotoid(l:win)
    execute 'edit' fnameescape(a:path)
    return ''
endfunction
]])


