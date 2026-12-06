-- catppuccin-latte theme for Neovim (vim.pack).
-- Installed by `theme set` to ~/.config/theme/nvim.lua and sourced at startup.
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
