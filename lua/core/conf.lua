------------------------------
-- for other configurations --
------------------------------

-- function to set autogroups easily
-- https://github.com/Th3Whit3Wolf/dots/blob/main/private_dot_config/private_nvim/private_lua/private_autocmd.lua
local function augroups(definitions)
  for group_name, definition in pairs(definitions) do
    vim.api.nvim_command("augroup " .. group_name)
    vim.api.nvim_command("autocmd!")
    for _, def in ipairs(definition) do
      local command = table.concat(vim.tbl_flatten({ "autocmd", def }), " ")
      vim.api.nvim_command(command)
    end
    vim.api.nvim_command("augroup END")
  end
end

-- Define our autocommands
local autocmds = {
  --- Current window has hybrid numbers
  --- All other windows have absolute numbers
  numberToggleConditional = {
    {
      "BufEnter,FocusGained,InsertLeave,CmdlineLeave", "*",
      [[if &ft !~# 'dashboard' | set relativenumber | endif]]
    },
    {
      "BufLeave,FocusLost,InsertEnter,CmdlineChanged,CmdlineEnter", "*",
      [[if &ft !~# 'dashboard' | set norelativenumber | endif]]
    },
  },
}
augroups(autocmds)

----------------------
-- highlight tweaks --
----------------------
vim.api.nvim_create_autocmd({"VimEnter", "ColorScheme"}, {
  group = vim.api.nvim_create_augroup('ColorTweaks', { clear = true }),
  pattern = "*",
  callback = function()
    ---@type any
    local visual = vim.api.nvim_get_hl(0, { name = "Visual", link = false})
    ---@cast visual vim.api.keyset.highlight
    if next(visual) ~= nil then
      visual.underline = true
      visual.bold = true
      vim.api.nvim_set_hl(0, "MiniCursorwordCurrent", visual)
    end
    ---@type any
    local cursor = vim.api.nvim_get_hl(0, { name = "Cursor", link = false })
    ---@cast cursor vim.api.keyset.highlight
    if next(cursor) ~= nil then
      vim.api.nvim_set_hl(0, "CurSearch", cursor)
      vim.api.nvim_set_hl(0, "MiniCursorword", cursor)
    end
  end
})

------------------------------------
-- Remember last position in file --
------------------------------------
vim.api.nvim_create_autocmd("BufReadPost", {
    callback = function()
        vim.cmd([[
      if line("'\"") > 0 && line("'\"") <= line("$") |
        exe "normal! g`\"" |
      endif
    ]])
    end,
})

--------------------
-- treat files as --
--------------------
vim.filetype.add({
  pattern = {
    -- ['*vifmrc'] = 'vim',
    -- ['*.vifm'] = 'vim',
  },
})
