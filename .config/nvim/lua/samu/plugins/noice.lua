return {
    {
        "folke/noice.nvim",
        event = "VeryLazy",

        dependencies = {
            "MunifTanjim/nui.nvim",
            "rcarriga/nvim-notify",
        },

        opts = {

            messages = {
                enabled = false,
            },

            lsp = {
                -- Let Noice render LSP markdown nicely
                override = {
                    ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
                    ["vim.lsp.util.stylize_markdown"] = true,
                },

                -- Documentation shown by :hover
                hover = {
                    enabled = true,
                },

                -- Function signature shown while typing arguments
                signature = {
                    enabled = true,

                    auto_open = {
                        enabled = true,
                        trigger = true,
                        throttle = 50,
                    },
                },
            },

            presets = {
                lsp_doc_border = true,
            },
        },
    },
}
