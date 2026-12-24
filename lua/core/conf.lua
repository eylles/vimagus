------------------------------
-- for other configurations --
------------------------------

------------------------------------
-- Hybrid line numbers per window --
------------------------------------
local num_group = vim.api.nvim_create_augroup("NumberToggleConditional", { clear = true })

vim.api.nvim_create_autocmd(
  { "BufEnter", "FocusGained", "InsertLeave", "CmdlineLeave" },
  {
    group = num_group,
    pattern = "*",
    callback = function()
      if vim.bo.filetype ~= "dashboard" and vim.wo.number then
        vim.wo.relativenumber = true
      end
    end,
  }
)

vim.api.nvim_create_autocmd(
  { "BufLeave", "FocusLost", "InsertEnter", "CmdlineChanged", "CmdlineEnter" },
  {
    group = num_group,
    pattern = "*",
    callback = function()
      if vim.bo.filetype ~= "dashboard" then
        vim.wo.relativenumber = false
      end
    end,
  }
)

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

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("VimGitColors", { clear = true }),
  pattern = { "magit", "git", "diff", "gitsendemail", "*git*", "*Git*", "*diff*", "*Diff*" },
  callback = function()
    -- diff colors according to colorscheme via mini.diff highlight groups
    -- gitgutter group
    vim.api.nvim_set_hl(0, "GitGutterAdd",    { link = "MiniDiffSignAdd" })
    vim.api.nvim_set_hl(0, "GitGutterChange", { link = "MiniDiffSignChange" })
    vim.api.nvim_set_hl(0, "GitGutterDelete", { link = "MiniDiffSignDelete" })
    -- diff hl group
    vim.api.nvim_set_hl(0, "diffAdded",       { link = "MiniDiffSignAdd" })
    vim.api.nvim_set_hl(0, "diffRemoved",     { link = "MiniDiffSignDelete" })
    vim.api.nvim_set_hl(0, "diffChanged",     { link = "MiniDiffSignChange" })
    -- magit hl group
    vim.api.nvim_set_hl(0, "magitDiffAdd",    { link = "MiniDiffSignAdd" })
    vim.api.nvim_set_hl(0, "magitDiffDelete", { link = "MiniDiffSignDelete" })
    vim.api.nvim_set_hl(0, "magitDiffChange", { link = "MiniDiffSignChange" })
  end,
})

------------------------------------
-- Remember last position in file --
------------------------------------
vim.api.nvim_create_autocmd("BufReadPost", {
  group = vim.api.nvim_create_augroup("LastPosition", { clear = true }),
  callback = function(args)
    local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
    local line_count = vim.api.nvim_buf_line_count(args.buf)
    if mark[1] > 0 and mark[1] <= line_count then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-------------------------
-- Auto-clear hlsearch --
-------------------------

local search_keys = { "<CR>", "n", "N", "*", "#", "?", "/" }

vim.on_key(function(char)
  if vim.fn.mode() == "n" then
    local new_hlsearch = vim.tbl_contains(search_keys, vim.fn.keytrans(char))
    if vim.opt.hlsearch:get() ~= new_hlsearch then
      vim.opt.hlsearch = new_hlsearch
    end
  end
end, vim.api.nvim_create_namespace("auto_hlsearch"))

----------------------------------------
-- Open vifm when launching on a dir --
----------------------------------------
vim.api.nvim_create_autocmd("BufEnter", {
  group = vim.api.nvim_create_augroup("HijackDirectory", { clear = true }),
  callback = function(args)
    local path = vim.api.nvim_buf_get_name(args.buf)
    if path ~= "" and vim.fn.isdirectory(path) == 1 then
      -- Replace the directory buffer with an empty scratch buffer so netrw doesn't trigger
      vim.cmd.enew()
      vim.api.nvim_buf_delete(args.buf, { force = true })
      -- Open Floaterm vifm (which uses your vifmrun wrapper) in that directory
      vim.cmd("leftabove vertical 140Vifm " .. vim.fn.fnameescape(path))
    end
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
  extension = {
    rasi = "rasi",
    rofi = "rasi",
    wofi = "rasi",
  },
})
