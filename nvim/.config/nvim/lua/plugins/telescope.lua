return {
    'nvim-telescope/telescope.nvim',
    version = '*',
    dependencies = {
        'nvim-lua/plenary.nvim',
        -- optional but recommended
        { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    },
    cmd = 'Telescope',
    keys = {
        { '<leader> ',  '<cmd>Telescope find_files<CR>',                desc = 'Find files' },
        {
            '<leader>fa',
            function()
                require('telescope.builtin').find_files({ hidden = true, no_ignore = true })
            end,
            desc = 'Find all files (hidden & ignored)',
        },
        { '<leader>/',  '<cmd>Telescope current_buffer_fuzzy_find<CR>', desc = 'Search in buffer' },
        { '<leader>fb', '<cmd>Telescope buffers<CR>',                   desc = 'Find buffers' },
        { '<leader>fg', '<cmd>Telescope live_grep<CR>',                 desc = 'Live grep' },
        { '<leader>fw', '<cmd>Telescope grep_string<CR>',               desc = 'Grep word under cursor' },
        { '<leader>fh', '<cmd>Telescope help_tags<CR>',                 desc = 'Find help tags' },
        { '<leader>fd', '<cmd>Telescope diagnostics<CR>',               desc = 'Find diagnostics' },
        { '<leader>fk', '<cmd>Telescope keymaps<CR>',                   desc = 'Find keymaps' },
        { '<leader>fs', '<cmd>Telescope lsp_document_symbols<CR>',      desc = 'Document symbols' },
        { '<leader>ft', '<cmd>TodoTelescope<CR>',                       desc = 'Find TODOs' },
        { '<leader>fr', '<cmd>Telescope resume<CR>',                    desc = 'Resume last search' },
        { '<leader>gf', '<cmd>Telescope git_files<CR>',                 desc = 'Git files' },
        { '<leader>gs', '<cmd>Telescope git_status<CR>',                desc = 'Git status' },
        { '<leader>gc', '<cmd>Telescope git_commits<CR>',               desc = 'Git commits' },
    },
    config = function()
        require('telescope').setup({})
        require('telescope').load_extension('fzf')
    end,
}
