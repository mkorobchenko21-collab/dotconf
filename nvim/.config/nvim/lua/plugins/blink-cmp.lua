local auto_show = true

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
    end,

    opts = {
        keymap = {
            preset = "default",
            -- <C-n>/<C-p> navigate blink's menu only while it is open. With
            -- auto_show disabled the menu is closed, so "fallback" passes the
            -- raw key through and Neovim's built-in buffer-word completion runs.
            ["<C-n>"] = { "select_next", "fallback" },
            ["<C-p>"] = { "select_prev", "fallback" },
        },
        completion = {
            menu = {
                max_height = 5,
                auto_show = function() return auto_show end,
                direction_priority = { "s", "n" },
            },
            documentation = {
                auto_show = true,
            },
        },
    },
}
