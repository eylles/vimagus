--------------------
-- plugin configs --
--------------------

---------------
-- smartyank --
---------------
require('smartyank').setup({
  highlight = {
    enabled = true,         -- highlight yanked text
    higroup = "IncSearch",  -- highlight group of yanked text
    timeout = 2000,         -- timeout for clearing the highlight
  },
  clipboard = {
    enabled = true
  },
  tmux = {
    enabled = true,
    -- remove `-w` to disable copy to host client's clipboard
    cmd = { 'tmux', 'set-buffer', '-w' }
  },
  osc52 = {
    enabled = true,
    -- escseq = 'tmux',     -- use tmux escape sequence, only enable if
                            -- you're using tmux and have issues (see #4)
    ssh_only = false,        -- false to OSC52 yank also in local sessions
    silent = false,         -- true to disable the "n chars copied" echo
    echo_hl = "Directory",  -- highlight group of the OSC52 echo message
  },
  -- By default copy is only triggered by "intentional yanks" where the
  -- user initiated a `y` motion (e.g. `yy`, `yiw`, etc). Set to `false`
  -- if you wish to copy indiscriminately:
  validate_yank = true,
  --
  -- For advanced customization set to a lua function returning a boolean
  -- for example, the default condition is:
  -- validate_yank = function() return vim.v.operator == "y" end,
})

---------------------
-- sensible basics --
---------------------
require('mini.basics').setup( {
  -- Options. Set field to `false` to disable.
  options = {
    -- Basic options ('number', 'ignorecase', and many more)
    basic = true,

    -- Extra UI features ('winblend', 'listchars', 'pumheight', ...)
    extra_ui = true,

    -- Presets for window borders ('single', 'double', ...)
    -- Default 'auto' infers from 'winborder' option
    win_borders = 'auto',
  },

  -- Mappings. Set field to `false` to disable.
  mappings = {
    -- Basic mappings (better 'jk', save with Ctrl+S, ...)
    basic = true,

    -- Prefix for mappings that toggle common options ('wrap', 'spell', ...).
    -- Supply empty string to not create these mappings.
    option_toggle_prefix = [[<leader>\]],

    -- Window navigation with <C-hjkl>, resize with <C-arrow>
    windows = false,

    -- Move cursor in Insert, Command, and Terminal mode with <M-hjkl>
    move_with_alt = true,
  },

  -- Autocommands. Set field to `false` to disable
  autocommands = {
    -- Basic autocommands (highlight on yank, start Insert in terminal, ...)
    basic = false,

    -- Set 'relativenumber' only in linewise and blockwise Visual mode
    relnum_in_visual_mode = false,
  },

  -- Whether to disable showing non-error feedback
  silent = false,
})

------------------
-- fuzzy search --
------------------
require('mini.fuzzy').setup()

---------------
-- autopairs --
---------------
require('mini.pairs').setup()

------------------
-- text objects --
------------------
require('mini.ai').setup()

--------------
-- surround --
--------------
require('mini.surround').setup()

----------------
-- commentary --
----------------
require('mini.comment').setup()

---------------
-- operators --
---------------
require('mini.operators').setup()

----------------
-- unimpaired --
----------------
require('mini.bracketed').setup()

--------------------
-- tmux navigator --
--------------------
vim.g.tmux_navigator_insert_mode = 1

-------------
-- vimwiki --
-------------
vim.g.vimwiki_list = { { path = '~/Documents/wiki', syntax = 'default', ext = '.wiki'} }
vim.g.vimwiki_table_mappings = 0
vim.g.vimwiki_global_ext = 0
vim.g.vimwiki_conceallevel = 1

-----------------------
-- buffer management --
-----------------------
require('mini.bufremove').setup()

--------------
-- vim suda --
--------------
vim.g.suda_smart_edit = 1

-----------
-- files --
-----------
require('mini.pick').setup()

----------
-- vifm --
----------

vim.g.floaterm_opener = "edit"
vim.g.vifm_embed_split = 1
if vim.fn.executable("vifmrun") == 1 then
  vim.g.vifm_exec = "vifmrun"
  vim.g.floaterm_vifm_cmd = "vifmrun"
end
