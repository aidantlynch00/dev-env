-- everforest theme for nvim
vim.opt.termguicolors = true
vim.pack.add({
	{ src = "https://github.com/neanias/everforest-nvim" },
}, { confirm = false })
require("everforest").setup({
	transparent_background_level = 2,
})
vim.cmd.colorscheme("everforest")
