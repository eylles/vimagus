local Plug = vim.fn['plug#']
vim.call('plug#begin')
Plug('junegunn/vim-plug')

-- Colorscheme
Plug('RedsXDD/neopywal.nvim', { ['branch'] = 'master', ['as'] = 'neopywal' })

-- mini.nvim
Plug('nvim-mini/mini.nvim', { ['branch'] = 'stable' })

-- table mode
Plug('dhruvasagar/vim-table-mode')

-- colorizer for colors in files
Plug('NvChad/nvim-colorizer.lua')

-- rainbow delimiters
Plug('HiPhish/rainbow-delimiters.nvim', { ['tag'] = 'v0.12.0'})

-- undo tree (loads when pressing <leader>u / :UndotreeToggle)
Plug('mbbill/undotree', { ['on'] = 'UndotreeToggle' })

-- csv shenanigans (loads on .csv files or CSV commands)
Plug('chrisbra/csv.vim', { ['for'] = 'csv', ['on'] = { 'CSVTabularize', 'ArrangeColumn' } })

-- awesome integration
Plug('intrntbrn/awesomewm-vim-tmux-navigator')

-- wiki & calendar (loads on .wiki files or wiki/calendar commands)
Plug('mattn/calendar-vim', { ['on'] = { 'Calendar', 'CalendarH', 'CalendarVR', 'CalendarT' } })
Plug('vimwiki/vimwiki', { ['for'] = 'vimwiki', ['on'] = { 'VimwikiIndex', 'VimwikiDiaryIndex', 'VimwikiMakeDiaryNote' } })

-- tpope goodness
Plug('tpope/vim-repeat')
Plug('tpope/vim-git')
Plug('tpope/vim-eunuch')

-- fix for sudo operations within nvim
Plug('lambdalisue/vim-suda')

-- document writing (loads only for LaTeX / BibTeX files)
Plug('lervag/vimtex', { ['tag'] = 'v2.18', ['for'] = { 'tex', 'plaintex', 'bib' } })

-- smart yanking
Plug('ibhagwan/smartyank.nvim')

-- git (loads when opening Magit with <Leader>M)
Plug('jreybert/vimagit', { ['on'] = { 'Magit', 'MagitOnly' } })

-- risc v asm syntax (loads only for RISC-V / assembly files)
Plug('henry-hsieh/riscv-asm-vim', { ['for'] = { 'riscv', 'asm' } })

-- filetree
Plug('nvim-tree/nvim-web-devicons')
Plug('MunifTanjim/nui.nvim')

-- diagnostic lines
Plug('https://git.sr.ht/~whynothugo/lsp_lines.nvim')


Plug('folke/noice.nvim')

-- status line
Plug('nvim-lualine/lualine.nvim')

-- treesitter
Plug('nvim-treesitter/nvim-treesitter', { ['tag'] = 'v0.9.3' , ['do'] = ':TSUpdate'})

-- LSP Support
Plug('neovim/nvim-lspconfig', { ['tag'] = 'v2.0.0'})

-- floaterm (loads when running :FloatermNew / <leader>n)
Plug('voldikss/vim-floaterm', { ['on'] = { 'FloatermNew', 'FloatermToggle' } })

-- vifm
Plug('vifm/vifm.vim')

-- Autocompletion
Plug('hrsh7th/cmp-nvim-lsp')
Plug('hrsh7th/nvim-cmp')
Plug('saadparwaiz1/cmp_luasnip')
Plug('hrsh7th/cmp-nvim-lua')
Plug('hrsh7th/cmp-buffer')
Plug('hrsh7th/cmp-path')
Plug('andersevenrud/cmp-tmux')
Plug('amarakon/nvim-cmp-buffer-lines')
Plug('hrsh7th/cmp-nvim-lsp-signature-help')
Plug('ray-x/cmp-treesitter')
Plug('hrsh7th/cmp-omni')
Plug('SergioRibera/cmp-dotenv')
Plug('onsails/lspkind.nvim')
Plug('L3MON4D3/LuaSnip')
Plug('rafamadriz/friendly-snippets')

-- mason
Plug('williamboman/mason.nvim', { ['tag'] = 'v1.11.0'})
Plug('williamboman/mason-lspconfig.nvim', { ['tag'] = 'v1.32.0'})
vim.call('plug#end')
