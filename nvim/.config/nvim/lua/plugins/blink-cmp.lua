local auto_show = true

-- blink.cmp has no public API for changing menu height at runtime.
-- Both of these are internal and may break on future 1.x releases.
local function set_menu_height(height)
    local ok, menu = pcall(require, "blink.cmp.completion.windows.menu")
    if ok and menu.win and menu.win.config then
        menu.win.config.max_height = height
    end
end

    local ok_cfg, cfg = pcall(require, "blink.cmp.config")
    if ok_cfg and cfg.completion and cfg.completion.menu then
        cfg.completion.menu.max_height = height
    end
end

return {
    "saghen/blink.cmp",
    version = "1.*",
    lazy = false,
    -- only needed for the "snippets" source to have useful snippets
    dependencies = { "rafamadriz/friendly-snippets" },

    keys = {
        {
            "<M-b>",
            function()
                auto_show = not auto_show
                if not auto_show then require("blink.cmp").hide() end
                vim.notify("Blink auto_show: " .. tostring(auto_show))
            end,
            mode = { "n", "i" },
            desc = "Toggle blink.cmp auto_show",
        },
    },

    config = function(_, opts)
        require("blink.cmp").setup(opts)

        vim.api.nvim_create_autocmd("User", {
            pattern = "BlinkCmpMenuClose",
            callback = function() set_menu_height(3) end,
        })
    end,

    opts = {
        keymap = {
            preset = "default",
            ["<C-Space>"] = {
                function(cmp)
                    if cmp.is_menu_visible() then
                        return cmp.show_documentation()
                    end
                    set_menu_height(10)
                    return cmp.show()
                end,
            },
            -- <C-e>, <C-y>, <C-n>, <C-p> come from the "default" preset.
            -- Keep the preset's fallback_to_mappings for C-n/C-p.
        },
        completion = {
            menu = {
                max_height = 3,
                auto_show = function() return auto_show end,
                direction_priority = { "s", "n" },
            },
            ghost_text = { enabled = false },
            documentation = {
                auto_show = true,
                auto_show_delay_ms = 500,
            },
        },
        sources = {
            -- "buffer" removed: still reachable as the LSP provider's fallback.
            -- Add "buffer" back if you want buffer words even when LSP has results.
            default = { "lsp", "path", "snippets" },
        },
    },
}
