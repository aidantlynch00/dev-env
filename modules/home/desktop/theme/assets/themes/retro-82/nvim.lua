-- retro-82 theme for nvim
vim.opt.termguicolors = true
vim.pack.add({
	{ src = "https://github.com/OldJobobo/retro-82.nvim" },
}, { confirm = false })
vim.cmd.colorscheme("retro-82")
