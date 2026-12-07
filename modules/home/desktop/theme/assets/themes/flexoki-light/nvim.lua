-- flexoki-light theme for nvim
vim.opt.termguicolors = true
vim.pack.add({
	{ src = "https://github.com/kepano/flexoki-neovim" },
}, { confirm = false })
vim.cmd.colorscheme("flexoki-light")
