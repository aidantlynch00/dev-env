-- solitude theme for nvim
vim.opt.termguicolors = true
vim.pack.add({
	{ src = "https://github.com/ficcdaf/ashen.nvim" },
}, { confirm = false })
vim.cmd.colorscheme("ashen")
