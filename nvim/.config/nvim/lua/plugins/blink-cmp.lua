local Is_auto_show = true

local function set_menu_height(height)
    local ok, menu = pcall(require, "blink.cmp.completion.windows.menu")
    if ok and menu.config then
        menu.config.max_height = height
    end
end

vim.api.nvim_create_autocmd("User", {
    pattern = "BlinkCmpMenuClose",
    callback = function()
        set_menu_height(3)
    end,
})

return {
    "saghen/blink.cmp",
    version = "1.*",
    lazy = false,
    keys = {
        {
            "<M-b>",
            function()
                Is_auto_show = not Is_auto_show
                vim.notify("Blink auto_show: " .. tostring(Is_auto_show))
            end,
            mode = { "n", "i" },
            desc = "Toggle blink.cmp auto_show",
        },
    },
    opts = {
        keymap = {
            preset = "default",
            ["<C-Space>"] = {
                function(cmp)
                    if cmp.is_visible() then
                        return cmp.show_documentation()
                    end
                    set_menu_height(10)
                    return cmp.show()
                end,
            },
            ["<C-e>"] = { "cancel", "fallback" },
            ["<C-y>"] = { "accept", "fallback" },
            ["<C-n>"] = { "select_next", "fallback" },
            ["<C-p>"] = { "select_prev", "fallback" },
        },
        completion = {
            menu = {
                max_height = 3,
                auto_show = function()
                    return Is_auto_show
                end,
                direction_priority = { "s", "n" },
            },
            documentation = {
                auto_show = true,
                auto_show_delay_ms = 500
            }
        },
        sources = {
            default = { "lsp", "path", "snippets" },
            providers = {
                copilot = {
                    name = "copilot",
                    module = "blink-copilot",
                    async = true,
                },
            }
        }
    }
}
