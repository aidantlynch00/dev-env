-- matte-black theme for nvim
vim.opt.termguicolors = true
vim.pack.add({
	{ src = "https://github.com/tahayvr/matteblack.nvim" },
}, { confirm = false })
vim.cmd.colorscheme("matteblack")
