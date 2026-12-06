-- hackerman theme for Neovim (vim.pack).
-- Installed by `theme set` to ~/.config/theme/nvim.lua and sourced at startup.
vim.pack.add({
	{ src = "https://github.com/bjarneo/aether.nvim" },
	{ src = "https://github.com/bjarneo/hackerman.nvim" },
}, { confirm = false })
vim.cmd.colorscheme("hackerman")
