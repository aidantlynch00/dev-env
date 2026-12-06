-- kanagawa theme for Neovim (vim.pack).
-- Installed by `theme set` to ~/.config/theme/nvim.lua and sourced at startup.
vim.pack.add({
	{ src = "https://github.com/rebelot/kanagawa.nvim" },
}, { confirm = false })
vim.cmd.colorscheme("kanagawa")
