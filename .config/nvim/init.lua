-- Set leader keys --
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- some timeout stuff --
vim.o.timeout = true
vim.otimoutlen = 300

-- Line Numbers --
vim.opt.number = true -- show current line number
vim.opt.relativenumber = true -- show relative line numbers

-- Tab --
vim.opt.expandtab = true -- turn <tab> into spaces
vim.opt.tabstop = 2 -- number of spaces of <tab>
vim.opt.shiftwidth = 2 -- number of spaces for each autoindent
vim.opt.softtabstop = 2

vim.opt.smartindent = true

-- Cases while searching
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- scrolling qol --
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8
vim.opt.wrap = false
vim.opt.signcolumn = "yes"

-- color column --
vim.opt.colorcolumn = "80"

-- clipboard 
vim.opt.clipboard = "unnamedplus"

-- Opens help files with a vertical split -- 
vim.api.nvim_create_autocmd("FileType", {
  pattern = {'help', 'man'},
  callback = function()
    local width = math.floor(vim.o.columns * 0.8)
    local height = math.floor(vim.o.lines * 0.8)
    local row = math.floor((vim.o.lines - height) / 2)
    local col = math.floor((vim.o.columns - width) / 2)

    vim.api.nvim_win_set_config(0, {
      relative = "editor",
      width = width,
      height = height,
      row = row,
      col = col,
      border = "rounded",
    })

    vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = true, silent = true })
  end,
})

-- Swaptime --
vim.opt.updatetime = 1000

-- Packages to install --
vim.pack.add({
  'https://github.com/nvim-lua/plenary.nvim', -- dependancy for others
  'https://github.com/nvim-tree/nvim-web-devicons',

  'https://github.com/ellisonleao/gruvbox.nvim', -- for colourscheme
  'https://github.com/folke/which-key.nvim', -- for key help

  'https://github.com/nvim-lualine/lualine.nvim', -- for lualine

  'https://github.com/nvim-treesitter/nvim-treesitter', -- treesitter because treesitter

  'https://github.com/nvim-mini/mini.pairs', -- for paired delimiters

  'https://github.com/nvim-telescope/telescope.nvim', -- for telescope
})

-- Colourscheme --
vim.cmd.colorscheme 'gruvbox'

-- setup plugins
-- lualine --
require("lualine").setup({theme = 'gruvbox'})

-- mini.pairs --
require('mini.pairs').setup()

-- whichkey --
local wk = require("which-key")

wk.setup({ preset = "helix" })

wk.add({
  { "<leader>w", proxy = "<c-w>", group = "windows" },
  { "<leader>f", group = "find (telescope)" }, 
  { "<leader>b", group = "buffers" },
})

-- telescope --
-- Telescope Keybinds --
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })

-- buffer key maps 
vim.keymap.set('n', '<leader>bd', "<cmd>bdelete<cr>", { desc = "Delete buffer" })
vim.keymap.set('n', '<leader>bd', "<cmd>bnext<cr>", { desc = "Next buffer" })

-- LSP config --
-- c/cpp
vim.lsp.config('clangd', {
  cmd = {'clangd'},
  filetypes = { 'c', 'cpp' },
  root_markers = { '.git', 'makefile', 'compile_commands.json' },
})

vim.lsp.enable('clangd')
