vim.pack.add({
    "https://github.com/carlos-algms/agentic.nvim",
})

vim.keymap.set('n', '<leader>cd', function()
    require("agentic").toggle()
end)

vim.keymap.set('n', '<leader>cs', function()
    require("agentic").stop_generation()
end)

vim.keymap.set({ 'n', 'v' }, '<leader>cn', function()
    require("agentic").new_session()
end)

vim.keymap.set('n', '<leader>cr', function()
    require("agentic").restore_session()
end)

vim.keymap.set('n', '<leader>ca', function()
    require("agentic").add_selection_or_file_to_context()
end)

vim.keymap.set('n', '<leader>cW', function()
    vim.g.agentic_worktree_switch_pending = true
    require('telescope').extensions.git_worktree.git_worktree()
end)
