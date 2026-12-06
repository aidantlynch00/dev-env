-- rose-pine theme for Neovim (vim.pack).
-- Installed by `theme set` to ~/.config/theme/nvim.lua and sourced at startup.
vim.pack.add({
	{ src = "https://github.com/rose-pine/neovim", name = "rose-pine" },
}, { confirm = false })
require("rose-pine").setup({
	styles = {
		transparency = true,
	},
})
vim.cmd.colorscheme("rose-pine-dawn")
