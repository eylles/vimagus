-------------------------------
-- autocommands ater plugins --
-------------------------------

-- Force overwrite the vim-eunuch commands with vim-suda replacements
vim.api.nvim_create_user_command('SudoWrite', 'SudaWrite', { force = true })
vim.api.nvim_create_user_command('SudoRead', 'SudaRead', { force = true })
