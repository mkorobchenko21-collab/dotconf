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
            -- Copilot setup
            vim.lsp.config('copilot', {
                cmd = { 'copilot-language-server', '--stdio' },
                root_markers = { '.git' },
                init_options = {
                    editorInfo = {
                        name = 'Neovim', version = tostring(vim.version()) },
                    editorPluginInfo = { name = 'Neovim', version = tostring(vim.version()) },
                },
            })

            vim.api.nvim_create_autocmd("LspAttach", {
                callback = function(args)
                    local client = vim.lsp.get_client_by_id(args.data.client_id)
                    if client and client.name == "copilot" then
                        vim.lsp.inline_completion.enable(true, { bufnr = args.buf })
                    end
                end,
            })

            vim.keymap.set({ "n", "i" }, "<M-c>", function()
                local copilot_active = vim.lsp.inline_completion.is_enabled()
                vim.lsp.inline_completion.enable(not copilot_active)
                print("copliot: ", copilot_active and "disabled" or "enabled")
            end, { desc = "Toggle Copilot inline completion" })

            vim.keymap.set("i", "<M-l>", function()
                    if vim.lsp.inline_completion.is_enabled() then
                        vim.lsp.inline_completion.get()
                    end
                end,
                { desc = "Accept Copilot inline completion" })

            -- postgres lsp config
            vim.lsp.config("postgres_lsp", {
                filetypes = { "sql", "pgsql" },
            })


            vim.lsp.enable({ "postgres_lsp", "copilot" })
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
        },
    }
}
