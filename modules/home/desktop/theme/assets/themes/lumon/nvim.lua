-- lumon theme for nvim
vim.opt.termguicolors = true
vim.pack.add({
	{ src = "https://github.com/omacom-io/lumon.nvim" },
}, { confirm = false })
vim.cmd.colorscheme("lumon")
