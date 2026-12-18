return {
    {
        "mason-org/mason.nvim",
        opts = {
            ui = {
                icons = {
                    package_installed = "✓",
                    package_pending = "➜",
                    package_uninstalled = "✗"
                }
            }
        },
    },
    {
        "neovim/nvim-lspconfig",
        lazy = false,
        config = function()
            require("config.copilot-ls").setup()

            -- postgres lsp config
            vim.lsp.config("postgres_lsp", {
                filetypes = { "sql", "pgsql" },
            })
        end
    },

    {
        "mason-org/mason-lspconfig.nvim",
        dependencies = {
            "mason-org/mason.nvim",
            "neovim/nvim-lspconfig",
        },
        opts = {
            ensure_installed = {
                "lua_ls",
                "pyright",
                "clangd",
                "bashls",
                "cmake",
                "cssls",
                "html",
                "jsonls",
                "dockerls",
                "postgres_lsp",
                "copilot",
            },
            automatic_enable = {
                exclude = { "copilot" },
            },
        },
    }
}
