vim.cmd.colorscheme("vscode")

vim.api.nvim_set_hl(0, "CursorLine", {
  bg = "#274266",
})

vim.api.nvim_set_hl(0, "LineNr", {
  fg = "#909090",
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
