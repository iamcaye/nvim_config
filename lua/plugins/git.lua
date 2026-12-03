require('gitsigns').setup({
    signs = {
        add = { text = '+' },
        change = { text = '~' },
        delete = { text = '_' },
        topdelete = { text = '‾' },
        changedelete = { text = '~' },
    },
    current_line_blame = true,
    on_attach = function(bufnr)
        local gitsigns = require('gitsigns')
        local snacks = require('snacks')

        local map = function(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
        end

        map('n', ']c', function()
            if vim.wo.diff then
                vim.cmd.normal({ ']c', bang = true })
            else
                gitsigns.nav_hunk('next')
            end
        end, 'Next git change')

        map('n', '[c', function()
            if vim.wo.diff then
                vim.cmd.normal({ '[c', bang = true })
            else
                gitsigns.nav_hunk('prev')
            end
        end, 'Previous git change')

        map({ 'n', 'v' }, '<leader>hs', gitsigns.stage_hunk, 'Stage hunk')
        map({ 'n', 'v' }, '<leader>hr', gitsigns.reset_hunk, 'Reset hunk')
        map('n', '<leader>hS', gitsigns.stage_buffer, 'Stage buffer')
        map('n', '<leader>hR', gitsigns.reset_buffer, 'Reset buffer')
        map('n', '<leader>hp', gitsigns.preview_hunk, 'Preview hunk')
        map('n', '<leader>hb', gitsigns.blame_line, 'Blame line')
        map('n', '<leader>gB', gitsigns.blame, 'Blame file')
        map('n', '<leader>hd', gitsigns.diffthis, 'Diff against index')
        map('n', '<leader>hD', function()
            gitsigns.diffthis('@')
        end, 'Diff against last commit')
    end,
})

require('Comment').setup()

require('worktrees').setup({
    switch_file_command = 'Oil',
    hooks = {
        -- Terminals keep the cwd they were opened with, so any left over
        -- from the old worktree are stale after a switch. Prune them out of
        -- the terminal orchestrator's slots (lua/config/terminal.lua), then
        -- land in a fresh one already cd'd into the new worktree.
        on_switch = function(from, _)
            local term = require('config.terminal')
            term.prune_under(from)
            term.open('split')
        end,
    },
})

vim.keymap.set('n', '<leader>gw', function()
    Snacks.picker.worktrees()
end, { desc = 'Switch worktree' })

vim.keymap.set('n', '<leader>gW', function()
    Snacks.picker.worktrees_new()
end, { desc = 'New worktree' })

vim.keymap.set('n', '<leader>gx', function()
    Snacks.picker.worktrees_remove()
end, { desc = 'Remove worktree' })
