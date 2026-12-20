local M = {}

function M.setup()
    vim.lsp.config("copilot", {
        cmd = { "copilot-language-server", "--stdio" },
        root_markers = { ".git" },
        init_options = {
            editorInfo = {
                name = "Neovim",
                version = tostring(vim.version()),
            },
            editorPluginInfo = {
                name = "Neovim",
                version = tostring(vim.version()),
            },
        },
    })

    vim.lsp.inline_completion.enable(true)

    -- Toggle the Copilot language server on or off.
    vim.keymap.set({ "n", "i" }, "<M-c>", function()
        local enabled = not vim.lsp.is_enabled("copilot")
        vim.lsp.enable("copilot", enabled)
        vim.notify("Copilot LSP: " .. (enabled and "ON" or "OFF"), vim.log.levels.INFO)
    end, { desc = "Toggle Copilot LSP" })

    -- Toggle inline suggestions for the current buffer.
    vim.keymap.set({ "n", "i" }, "<M-i>", function()
        local filter = { bufnr = 0 }
        local enabled = not vim.lsp.inline_completion.is_enabled(filter)
        vim.lsp.inline_completion.enable(enabled, filter)
        vim.notify("Copilot inline suggestions: " .. (enabled and "ON" or "OFF"))
    end, { desc = "Toggle inline completions" })

    -- Accept the currently displayed inline completion.
    vim.keymap.set("i", "<M-l>", function()
        if vim.lsp.is_enabled("copilot") then
            vim.lsp.inline_completion.get()
        end
    end, { desc = "Accept Copilot inline completion" })
end

return M
