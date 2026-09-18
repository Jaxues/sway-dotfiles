local vim = vim -- Ignores local warning

vim.opt.number = true
vim.opt.hlsearch = true
vim.opt.wrap = false
vim.opt.tabstop = 2
vim.opt.expandtab = false

vim.g.mapleader = " "
vim.opt.clipboard = "unnamedplus"
vim.opt.showmode = false
vim.o.cmdheight = 0
vim.diagnostic.config({ virtual_text = false })
vim.o.ignorecase = true
vim.o.smartcase = true


vim.opt.undofile = true -- do create an undo file
vim.o.swapfile = false


vim.opt.smartindent = true -- smart auto-indent
vim.opt.autoindent = true -- copy indent from current line
vim.opt.breakindent = true


vim.opt.autoread = true -- auto-reload changes if outside of neovim
vim.opt.autowrite = false -- do not auto-save

-- Make normies suffer >:)
vim.keymap.set('n', '<left>', '<cmd>echo "Use h to move!!"<CR>')
vim.keymap.set('n', '<right>', '<cmd>echo "Use l to move!!"<CR>')
vim.keymap.set('n', '<up>', '<cmd>echo "Use k to move!!"<CR>')
vim.keymap.set('n', '<down>', '<cmd>echo "Use j to move!!"<CR>')


-- Packages
vim.pack.add{
				"https://github.com/nvim-lualine/lualine.nvim",
				"https://github.com/vimwiki/vimwiki",
				"https://github.com/Mofiqul/dracula.nvim",
				{
								src = "https://github.com/nvim-treesitter/nvim-treesitter",
								branch = "main",
								build = ":TSUpdate",
				},
				"https://github.com/ibhagwan/fzf-lua",
				"https://github.com/neovim/nvim-lspconfig",
				"https://github.com/nvim-mini/mini.nvim",
				"https://github.com/L3MON4D3/LuaSnip",
				'https://github.com/saghen/blink.lib',
				{
        src = "https://github.com/saghen/blink.cmp",
        version = vim.version.range("1.*"),
        build = function()
            require("blink.cmp").build():wait()
        end,
				},
}


-- Vimwiki config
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

vim.keymap.set("n", "j", function()
	return vim.v.count == 0 and "gj" or "j"
end, { expr = true, silent = true, desc = "Down (wrap-aware)" })
vim.keymap.set("n", "k", function()
	return vim.v.count == 0 and "gk" or "k"
end, { expr = true, silent = true, desc = "Up (wrap-aware)" })

vim.keymap.set("v", "<", "<gv", { desc = "Indent left and reselect" })
vim.keymap.set("v", ">", ">gv", { desc = "Indent right and reselect" })

vim.api.nvim_create_autocmd("BufReadPost", {
	group = augroup,
	desc = "Restore last cursor position",
	callback = function()
		if vim.o.diff then -- except in diff mode
			return
		end

		local last_pos = vim.api.nvim_buf_get_mark(0, '"') -- {line, col}
		local last_line = vim.api.nvim_buf_line_count(0)

		local row = last_pos[1]
		if row < 1 or row > last_line then
			return
		end

		pcall(vim.api.nvim_win_set_cursor, 0, last_pos)
	end,
})
vim.api.nvim_create_autocmd("FileType", {
	group = augroup,
	pattern = { "markdown", "text", "gitcommit" },
	callback = function()
		vim.opt_local.wrap = true
		vim.opt_local.linebreak = true
		vim.opt_local.spell = true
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


-- Complete Setup
-- Blink CMp and Luasnip
require("luasnip").setup {}
require("luasnip.loaders.from_lua").load({paths="~/.config/nvim/snippets/"})
require("blink.cmp").setup{
	keymap = {
		preset = "none",
		["<C-Space>"] = { "show", "hide" },
		["<CR>"] = { "accept", "fallback" },
		["<C-j>"] = { "select_next", "fallback" },
		["<C-k>"] = { "select_prev", "fallback" },
		["<Tab>"] = { "snippet_forward", "fallback" },
		["<S-Tab>"] = { "snippet_backward", "fallback" },
	},
	appearance = { nerd_font_variant = "mono" },
	completion = {
		menu = {
			auto_show = function()
				return vim.bo.filetype ~= "markdown"
			end,
		},
	},
	sources = { default = { "lsp", "path", "buffer", "snippets" } },
	snippets = {
					preset='luasnip'
	},
}

-- via an autocmd
vim.api.nvim_create_autocmd('BufEnter', {
  pattern = '*.md',
  callback = function()
    vim.b.completion = false
  end,
})


vim.lsp.config["*"] = {
	capabilities = require("blink.cmp").get_lsp_capabilities(),
}

vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			diagnostics = { globals = { "vim" } },
			telemetry = { enable = false },
		},
	},
})
-- Mini.nvim
require("mini.comment").setup()
require("mini.trailspace").setup()
require("mini.pairs").setup()
require("mini.clue").setup()
require("mini.diff").setup({
	view = {
		style = "sign",
		signs = { add = "▎", change = "▎", delete = "▎" },
	},
})


-- Status Line
require("lualine").setup()
vim.cmd [[colorscheme dracula]]
