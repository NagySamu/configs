return {
    'neovim/nvim-lspconfig',
    dependencies =   {
        {
            "folke/lazydev.nvim",
            ft = "lua", -- only load on lua files
            opts = {
                library = {
                    -- See the configuration section for more details
                    -- Load luvit types when the `vim.uv` word is found
                    { path = "${3rd}/luv/library", words = { "vim%.uv" } },
                },
            },
        },
    },
    config = function()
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
        vim.lsp.enable({ "lua_ls", "pyright", "clangd" })
        vim.api.nvim_create_autocmd("LspAttach", {
            group = vim.api.nvim_create_augroup("UserLspDiagnostics", { clear = true }),
            callback = function(args)
                vim.api.nvim_create_autocmd("CursorHold", {
                    buffer = args.buf,
                    callback = function()
                        local line = vim.api.nvim_win_get_cursor(0)[1] - 1
                        local col = vim.api.nvim_win_get_cursor(0)[2]

                        local diagnostics = vim.diagnostic.get(args.buf, {
                            lnum = line,
                        })

                        for _, d in ipairs(diagnostics) do
                            if col >= d.col and col <= d.end_col then
                                vim.diagnostic.open_float(args.buf, {
                                    focusable = false,
                                    border = "rounded",
                                    scope = "cursor",
                                })
                                return
                            end
                        end
                    end,
                })
    end,
})
    end,
}
