-- rose-pine theme for nvim
vim.opt.termguicolors = true
vim.pack.add({
	{ src = "https://github.com/rose-pine/neovim", name = "rose-pine" },
}, { confirm = false })
require("rose-pine").setup({
	styles = {
		transparency = true,
	},
})
vim.cmd.colorscheme("rose-pine-dawn")
