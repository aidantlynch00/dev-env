-- lumon theme for Neovim (vim.pack).
-- Installed by `theme set` to ~/.config/theme/nvim.lua and sourced at startup.
vim.pack.add({
	{ src = "https://github.com/omacom-io/lumon.nvim" },
}, { confirm = false })
vim.cmd.colorscheme("lumon")
