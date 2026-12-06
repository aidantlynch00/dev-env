-- tokyo-night theme for Neovim (vim.pack).
-- Installed by `theme set` to ~/.config/theme/nvim.lua and sourced at startup.
vim.pack.add({
	{ src = "https://github.com/folke/tokyonight.nvim" },
}, { confirm = false })
vim.cmd.colorscheme("tokyonight-night")
