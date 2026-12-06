-- everforest theme for Neovim (vim.pack).
-- Installed by `theme set` to ~/.config/theme/nvim.lua and sourced at startup.
vim.pack.add({
	{ src = "https://github.com/neanias/everforest-nvim" },
}, { confirm = false })
require("everforest").setup({
	transparent_background_level = 2,
})
vim.cmd.colorscheme("everforest")
