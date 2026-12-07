-- nord theme for nvim
vim.opt.termguicolors = true
vim.pack.add({
	{ src = "https://github.com/EdenEast/nightfox.nvim" },
}, { confirm = false })
vim.cmd.colorscheme("nordfox")
