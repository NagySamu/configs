return {
  'stevearc/oil.nvim',
  ---@module 'oil'
  ---@type oil.SetupOpts
  opts = {
        view_options = {
            show_hidden = true,
        },
        win_options = {
            number = false,
            relativenumber = false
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
    },
  -- Optional dependencies
  dependencies = { { "nvim-mini/mini.icons", opts = {} } },
  -- dependencies = { "nvim-tree/nvim-web-devicons" }, -- use if you prefer nvim-web-devicons
  -- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.
  lazy = false,
}
