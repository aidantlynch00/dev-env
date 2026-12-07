-- gruvbox theme for nvim
vim.opt.termguicolors = true
vim.pack.add({
	{ src = "https://github.com/ellisonleao/gruvbox.nvim" },
}, { confirm = false })
vim.cmd.colorscheme("gruvbox")
