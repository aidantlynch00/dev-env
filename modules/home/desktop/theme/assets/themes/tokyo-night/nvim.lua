-- tokyo-night theme for nvim
vim.opt.termguicolors = true
vim.pack.add({
	{ src = "https://github.com/folke/tokyonight.nvim" },
}, { confirm = false })
vim.cmd.colorscheme("tokyonight-night")
