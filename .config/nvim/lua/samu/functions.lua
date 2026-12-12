local M = {}

-- Start a Neovim VGserver
local server = vim.v.servername
if server == "" then
    server = vim.fn.serverstart()
end
vim.env.NVIM_LISTEN_ADDRESS = server


local AltZ = false
function M.expand()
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

function M.get_editor_win()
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
function M.toggle_terminal()
    local editor = M.get_editor_win()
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

function M.toggle_oil()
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

return M
