-- catppuccin-latte theme for nvim
vim.opt.termguicolors = true
vim.pack.add({
	{ src = "https://github.com/catppuccin/nvim", name = "catppuccin" },
}, { confirm = false })
require("catppuccin").setup({
	flavour = "latte",
	transparent_background = true,
	float = {
		transparent = true,
	},
})
vim.cmd.colorscheme("catppuccin-latte")
