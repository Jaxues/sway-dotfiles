
local vim = vim -- Ignores local warning
vim.opt.number = true
vim.opt.hlsearch = true
vim.opt.wrap = true
vim.opt.breakindent = true
vim.opt.tabstop = 2
vim.opt.expandtab = false
vim.g.mapleader = " "
vim.opt.clipboard = "unnamedplus"
vim.opt.showmode = false
vim.o.cmdheight = 0
vim.diagnostic.config({ virtual_text = false })
vim.o.swapfile = false
vim.o.wrap = false
vim.o.undofile = true
vim.o.ignorecase = true
vim.o.smartcase = true


-- Packages
--
vim.pack.add{
				"https://github.com/nvim-lualine/lualine.nvim",
				"https://github.com/vimwiki/vimwiki",
				"https://github.com/Mofiqul/dracula.nvim",
				"https://github.com/nvim-treesitter/nvim-treesitter",
				"https://github.com/ibhagwan/fzf-lua",
				"https://github.com/neovim/nvim-lspconfig"
}


vim.g.vimwiki_list = {
  {
    path = vim.fn.expand("~/Documents/vimwiki"),
    syntax = "markdown",
    ext = ".md",
  },
}


vim.api.nvim_create_augroup("VimwikiDracula", { clear = true })

vim.api.nvim_create_autocmd("FileType", {
  group = "VimwikiDracula",
  pattern = "vimwiki",
  callback = function()
    vim.cmd [[
      highlight VimwikiLink guifg=#bd93f9 gui=underline
      highlight VimwikiHeader1 guifg=#ff79c6 gui=bold
      highlight VimwikiHeader2 guifg=#ff79c6 gui=bold
      highlight VimwikiHeader3 guifg=#ff79c6 gui=bold
    ]]
  end,
})


-- Treesitter
require('nvim-treesitter').install('python', 'sql', 'lua')



-- Lsp settings
vim.lsp.enable('lua_ls')
vim.lsp.enable('pyright')


local builtin = require('fzf-lua').setup{}



-- fzf-lua bindings

vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')
-- Searches for files. Use instead of vimtree
vim.keymap.set('n', '<leader>ff', function() require('fzf-lua').files() end)
-- Search previously opened files
vim.keymap.set('n', '<leader>fp',function() require('fzf-lua').oldfiles() end)
-- Search files commited in git
vim.keymap.set('n', '<leader>fg',function() require('fzf-lua').git_files() end)
-- Search git commits
vim.keymap.set('n', '<leader>fc',function() require('fzf-lua').git_commits() end)
-- Grep for string in all files
vim.keymap.set('n', '<leader>fs',function() require('fzf-lua').live_grep() end)

-- Format file with lsp
vim.keymap.set('n', '<leader>lf', vim.lsp.buf.format)


-- Make normies suffer >:)
vim.keymap.set('n', '<left>', '<cmd>echo "Use h to move!!"<CR>')
vim.keymap.set('n', '<right>', '<cmd>echo "Use l to move!!"<CR>')
vim.keymap.set('n', '<up>', '<cmd>echo "Use k to move!!"<CR>')
vim.keymap.set('n', '<down>', '<cmd>echo "Use j to move!!"<CR>')

require("lualine").setup()
vim.cmd [[colorscheme dracula]]
