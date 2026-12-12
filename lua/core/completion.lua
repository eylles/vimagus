----------------
-- completion --
----------------

local lspkind = require('lspkind')
local cmp = require('cmp')
local luasnip = require('luasnip')
local main_sources = {
  -- Group 1: Fast, context-aware sources
  { name = 'nvim_lsp_signature_help' },
  { name = 'nvim_lsp' },
  { name = 'luasnip', option = { show_autosnippets = true } },
  { name = 'nvim_lua' },
  { name = 'path' },
  { name = 'omni', option = { disable_omnifuncs = { 'v:lua.vim.lsp.omnifunc' } } },
  { name = 'dotenv', keyword_length = 2 },
}
local fallback_sources = {
  -- Group 2: Text/fallback sources (only shown when Group 1 has no matches, >= 3 chars)
  {
    name = 'buffer',
    keyword_length = 3,
    max_item_count = 10,
    option = {
      get_bufnrs = function()
        local bufs = {}
        for _, buf in ipairs(vim.api.nvim_list_bufs()) do
          local byte_size = vim.api.nvim_buf_get_offset(buf, vim.api.nvim_buf_line_count(buf))
          if byte_size < 1024 * 100 then -- skip buffers > 100 KB
            bufs[#bufs + 1] = buf
          end
        end
        return bufs
      end,
    },
  },
  { name = 'buffer-lines', keyword_length = 4, max_item_count = 5 },
  { name = 'treesitter', keyword_length = 3, max_item_count = 10 },
}

if vim.env.TMUX and vim.env.TMUX ~= '' then
  table.insert(fallback_sources, {
    name = 'tmux',
    keyword_length = 3,
    max_item_count = 10,
    option = { all_panes = true, capture_history = true },
  })
end

cmp.setup({
  window = {
    completion = cmp.config.window.bordered(),
    documentation = cmp.config.window.bordered(),
  },
  mapping = cmp.mapping.preset.insert({
    ['<C-Space>'] = cmp.mapping.complete(),
    ['<C-f>'] = cmp.mapping(function(fallback)
        if luasnip.jumpable(1) then
          luasnip.jump(1)
        else
          fallback()
        end
      end, {'i', 's'}),
    ['<C-b>'] = cmp.mapping(function(fallback)
        if luasnip.jumpable(-1) then
          luasnip.jump(-1)
        else
          fallback()
        end
      end, {'i', 's'}),
    ['<C-u>']   = cmp.mapping.scroll_docs(-4),
    ['<C-d>']   = cmp.mapping.scroll_docs(4),
    ['<CR>'] = cmp.mapping.confirm({select = false}),
    ['<Tab>']   = cmp.mapping(function()
      if cmp.visible() then
        cmp.select_next_item({behavior = 'insert'})
      else
        cmp.complete()
      end
    end),
    ['<S-Tab>'] = cmp.mapping(function()
      if cmp.visible() then
        cmp.select_prev_item({behavior = 'insert'})
      else
        cmp.complete()
      end
    end),
  }),
  sources = cmp.config.sources(main_sources, fallback_sources),
  formatting = {
    fields = { 'abbr', 'icon', 'kind', 'menu' },
    format = lspkind.cmp_format({
      maxwidth = {
        -- prevent the popup from showing more than provided characters (e.g 50 will not show more than 50 characters)
        -- can also be a function to dynamically calculate max width such as
        -- menu = function() return math.floor(0.45 * vim.o.columns) end,
        menu = 50, -- leading text (labelDetails)
        abbr = 50, -- actual suggestion item
      },
      ellipsis_char = '...', -- when popup menu exceed maxwidth, the truncated part would show ellipsis_char instead (must define maxwidth first)
      show_labelDetails = true, -- show labelDetails in menu. Disabled by default

      -- The function below will be called before any actual modifications from lspkind
      -- so that you can provide more controls on popup customization. (See [#30](https://github.com/onsails/lspkind-nvim/pull/30))
      before = function (entry, vim_item)
        -- ...
        return vim_item
      end
    })
  }
})
