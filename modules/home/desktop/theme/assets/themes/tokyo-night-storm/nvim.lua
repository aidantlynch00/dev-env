-- tokyo-night-storm theme for Neovim (vim.pack).
-- Installed by `theme set` to ~/.config/theme/nvim.lua and sourced at startup.
vim.opt.termguicolors = true
vim.pack.add({
	{ src = "https://github.com/folke/tokyonight.nvim" },
}, { confirm = false })
require("tokyonight").setup({
	style = "storm",
	styles = {
		comments = { italic = false },
		keywords = { italic = false },
	},
})
vim.cmd.colorscheme("tokyonight-storm")
