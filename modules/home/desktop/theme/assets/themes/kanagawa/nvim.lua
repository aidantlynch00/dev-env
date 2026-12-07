-- kanagawa theme for nvim
vim.opt.termguicolors = true
vim.pack.add({
	{ src = "https://github.com/rebelot/kanagawa.nvim" },
}, { confirm = false })
vim.cmd.colorscheme("kanagawa")
