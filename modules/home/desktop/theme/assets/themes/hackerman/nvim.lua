-- hackerman theme for nvim
vim.opt.termguicolors = true
vim.pack.add({
	{ src = "https://github.com/bjarneo/aether.nvim" },
	{ src = "https://github.com/bjarneo/hackerman.nvim" },
}, { confirm = false })
vim.cmd.colorscheme("hackerman")
