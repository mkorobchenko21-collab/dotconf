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
            require("plugins.copilot-ls").setup()

            -- postgres lsp config
            vim.lsp.config("postgres_lsp", {
                filetypes = { "sql", "pgsql" },
            })


            vim.lsp.enable({ "postgres_lsp" })
        end
    },

    {
        "mason-org/mason-lspconfig.nvim",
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
                "postgres-language-server",
                "copilot",
            },
            automatic_enable = {
                exclude = { "copilot" },
            },
        },
    }
}
