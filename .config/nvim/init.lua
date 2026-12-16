--[[
=====================================================================
========                                    .-----.          ========
========         .----------------------.   | === |          ========
========         |.-""""""""""""""""""-.|   |-----|          ========
========         ||                    ||   | === |          ========
========         ||   KICKSTART.NVIM   ||   |-----|          ========
========         ||                    ||   | === |          ========
========         ||                    ||   |-----|          ========
========         ||:Tutor              ||   |:::::|          ========
========         |'-..................-'|   |____o|          ========
========         `"")----------------(""`   ___________      ========
========        /::::::::::|  |::::::::::\  \ no mouse \     ========
========       /:::========|  |==hjkl==:::\  \ required \    ========
========      '""""""""""""'  '""""""""""""'  '""""""""""'   ========
=====================================================================
--]]

-- run `:checkhealth` to check for errors in the config.
-- adds the vim-settings file to the config

-- ========================= VIM SETTINGS ===========================
require('vim._core.ui2').enable {}

-- Set <space> as the leader key
--  NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
vim.g.have_nerd_font = true

-- [[ Setting options ]]

-- Make line numbers default
vim.o.number = true
vim.o.cursorline = true
-- Enable mouse mode
vim.o.mouse = 'a'
-- Set tab width
vim.o.tabstop = 4
vim.o.shiftwidth = 4
-- Don't show the mode, since it's already in the status line
vim.o.showmode = false
-- Sync clipboard between OS and Neovim.
vim.schedule(function()
  vim.o.clipboard = 'unnamedplus'
end)
-- Enable break indent
vim.o.breakindent = true
vim.o.swapfile = false
-- Save undo history
vim.o.undofile = true
-- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
vim.o.ignorecase = true
vim.o.smartcase = true
-- Keep signcolumn on by default
vim.o.signcolumn = 'yes'
-- Decrease update time
vim.o.updatetime = 250
-- Decrease mapped sequence wait time
vim.o.timeoutlen = 300
-- Configure how new splits should be opened
vim.o.splitright = true
vim.o.splitbelow = true

vim.o.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }
vim.o.inccommand = 'split'
-- Minimal number of screen lines to keep above and below the cursor.
vim.o.scrolloff = 15
vim.o.confirm = true

vim.opt.termguicolors = true

-- Undo tree
vim.keymap.set('n', '<leader>u', function()
  vim.cmd.packadd 'nvim.undotree'
  require('undotree').open()
end, { desc = 'Toggle Builtin Undotree' })

-- [[ Basic Keymaps ]]
local map = vim.keymap.set

-- Clear highlights on search when pressing <Esc> in normal mode
map('n', '<Esc>', '<cmd>nohlsearch<CR>')
-- Diagnostic keymaps
map('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })

-- Visual Block mode
map('n', '<M-v>', '<C-v>', {desc = 'visual block mode'})

-- Highlight when yanking (copying) text
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})

-- ========================== PLUGINS =========================
vim.opt.packpath:prepend(vim.fn.stdpath 'data' .. '/site')
vim.pack.add {

  -- Dependency plugins
  { src = 'https://github.com/nvim-tree/nvim-web-devicons' },

  -- Color configurer
  { src = 'https://github.com/catppuccin/nvim', { name = 'catppuccin' } },

  -- Shows pending keybinds and what they do in a popup window
  { src = 'https://github.com/folke/which-key.nvim' },

  -- Status line plugin
  { src = 'https://github.com/nvim-lualine/lualine.nvim' },

  -- Automatically detects pairs such as {}()[]""'' to create closing pairs when opening pairs are created
  { src = 'https://github.com/windwp/nvim-autopairs' },

  -- Allows for quick navigation of text and better highlighting from f
  { src = 'https://github.com/folke/flash.nvim' },

  -- Used to install language parsers for tree sitter support
  { src = 'https://github.com/nvim-treesitter/nvim-treesitter' },

}

vim.cmd 'packloadall'

-- ===================== PLUGIN CONFIGURATION =================
--

require('nvim-treesitter').setup {
  ensure_installed = { 'lua' },
}

require('snacks').setup {
  image = { enabled = true },
  -- Shows how nested you are in curly braces or parenthasis for better clarity
  indent = { enabled = true },
  input = { enabled = true },
}

require('which-key').setup {
  icons = {
    mappings = vim.g.have_nerd_font,
  },
  spec = {
    { '<leader>t', group = '[T]oggle' },
  },
  win = {
    width = { min = 2.0 },
    height = { min = 5 },
  },
}

require('nvim-autopairs').setup {
  event = 'InsertEnter',
}

-- Catppuccin theme
require('catppuccin').setup {
  flavour = 'mocha',
  default_integrations = true,
  integrations = {
    gitsigns = true,
    treesitter = true,
    mini = {
      enabled = true,
    },
    which_key = true,
  },
}
-- Sets Catppuccin as the color scheme for Neovim
vim.cmd 'colorscheme catppuccin'

require('lualine').setup {
  options = {
    theme = 'catppuccin-nvim',
  },
}
-- flash keybinds
vim.keymap.set({ 'n', 'x', 'o' }, '<leader>f', function()
  require('flash').jump()
end, { desc = 'Flash' })
