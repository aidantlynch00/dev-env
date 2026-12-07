-- osaka-jade theme for nvim
vim.opt.termguicolors = true

local p = {
	bg = "#111c18",
	dark_bg = "#0c1512",
	darker_bg = "#090f0d",
	lighter_bg = "#23372B",
	fg = "#C1C497",
	dark_fg = "#81B8A8",
	light_fg = "#D6D5BC",
	bright_fg = "#F7E8B2",
	muted = "#53685B",
	accent = "#509475",
	selection = "#32473B",
	red = "#FF5345",
	orange = "#a2734b",
	yellow = "#459451",
	green = "#549e6a",
	cyan = "#2DD5B7",
	blue = "#509475",
	magenta = "#D2689C",
	brown = "#513925",
	bright_red = "#db9f9c",
	bright_yellow = "#E5C736",
	bright_green = "#63b07a",
	bright_cyan = "#8CD3CB",
	bright_blue = "#ACD4CF",
	bright_magenta = "#75bbb3",
}

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
	vim.cmd("syntax reset")
end
vim.o.background = "dark"
vim.g.colors_name = "osaka-jade"

local set = function(name, val)
	vim.api.nvim_set_hl(0, name, val)
end

-- core UI
set("Normal", { fg = p.fg, bg = p.bg })
set("NormalNC", { fg = p.fg, bg = p.bg })
set("NormalFloat", { fg = p.fg, bg = p.dark_bg })
set("FloatBorder", { fg = p.muted, bg = p.dark_bg })
set("SignColumn", { fg = p.dark_fg, bg = p.bg })
set("FoldColumn", { fg = p.muted, bg = p.bg })
set("LineNr", { fg = p.muted, bg = p.bg })
set("CursorLineNr", { fg = p.bright_fg, bg = p.bg, bold = true })
set("CursorLine", { bg = p.lighter_bg })
set("CursorColumn", { bg = p.lighter_bg })
set("ColorColumn", { bg = p.dark_bg })
set("WinSeparator", { fg = p.muted })
set("VertSplit", { fg = p.muted })
set("Folded", { fg = p.dark_fg, bg = p.dark_bg })
set("Visual", { fg = p.bright_fg, bg = p.selection })
set("VisualNOS", { link = "Visual" })
set("Search", { fg = p.darker_bg, bg = p.bright_yellow })
set("IncSearch", { fg = p.darker_bg, bg = p.bright_yellow, bold = true })
set("Substitute", { fg = p.bg, bg = p.red })
set("MatchParen", { fg = p.bright_fg, bg = p.muted, bold = true })
set("Pmenu", { fg = p.fg, bg = p.dark_bg })
set("PmenuSel", { fg = p.bright_fg, bg = p.selection })
set("PmenuSbar", { bg = p.darker_bg })
set("PmenuThumb", { bg = p.muted })
set("Title", { fg = p.accent, bold = true })
set("Directory", { fg = p.accent })
set("ErrorMsg", { fg = p.red, bold = true })
set("WarningMsg", { fg = p.yellow })
set("ModeMsg", { fg = p.fg, bold = true })
set("MoreMsg", { fg = p.green })
set("Question", { fg = p.green })
set("NonText", { fg = p.muted })
set("SpecialKey", { fg = p.muted })
set("Whitespace", { fg = p.muted })
set("Conceal", { fg = p.muted })
set("EndOfBuffer", { fg = p.darker_bg })
set("StatusLine", { fg = p.fg, bg = p.dark_bg })
set("StatusLineNC", { fg = p.muted, bg = p.darker_bg })
set("TabLine", { fg = p.muted, bg = p.darker_bg })
set("TabLineFill", { bg = p.darker_bg })
set("TabLineSel", { fg = p.bright_fg, bg = p.bg })

-- syntax
set("Comment", { fg = p.dark_fg })
set("Constant", { fg = p.orange })
set("String", { fg = p.green })
set("Character", { fg = p.green })
set("Number", { fg = p.bright_yellow })
set("Boolean", { fg = p.bright_yellow })
set("Float", { fg = p.bright_yellow })
set("Identifier", { fg = p.fg })
set("Function", { fg = p.accent })
set("Statement", { fg = p.magenta })
set("Keyword", { fg = p.magenta })
set("Conditional", { fg = p.magenta })
set("Repeat", { fg = p.magenta })
set("Label", { fg = p.magenta })
set("Operator", { fg = p.cyan })
set("Exception", { fg = p.magenta })
set("PreProc", { fg = p.cyan })
set("Include", { fg = p.cyan })
set("Macro", { fg = p.cyan })
set("Define", { fg = p.cyan })
set("Type", { fg = p.yellow })
set("StorageClass", { fg = p.yellow })
set("Structure", { fg = p.yellow })
set("Typedef", { fg = p.yellow })
set("Special", { fg = p.bright_cyan })
set("SpecialChar", { fg = p.bright_cyan })
set("Delimiter", { fg = p.dark_fg })
set("SpecialComment", { fg = p.dark_fg })
set("Debug", { fg = p.bright_cyan })
set("Underlined", { fg = p.blue })
set("Error", { fg = p.red, bold = true })
set("Todo", { fg = p.bg, bg = p.accent, bold = true })

-- diagnostics & diffs
set("DiagnosticError", { fg = p.red })
set("DiagnosticWarn", { fg = p.yellow })
set("DiagnosticInfo", { fg = p.blue })
set("DiagnosticHint", { fg = p.bright_cyan })
set("DiagnosticOk", { fg = p.green })
set("DiagnosticVirtualTextError", { fg = p.red })
set("DiagnosticVirtualTextWarn", { fg = p.yellow })
set("DiagnosticVirtualTextInfo", { fg = p.blue })
set("DiagnosticVirtualTextHint", { fg = p.bright_cyan })
set("DiagnosticUnderlineError", { sp = p.red, undercurl = true })
set("DiagnosticUnderlineWarn", { sp = p.yellow, undercurl = true })
set("DiagnosticUnderlineInfo", { sp = p.blue, undercurl = true })
set("DiagnosticUnderlineHint", { sp = p.bright_cyan, undercurl = true })
set("DiffAdd", { bg = p.lighter_bg })
set("DiffChange", { bg = p.dark_bg })
set("DiffDelete", { fg = p.red, bg = p.darker_bg })
set("DiffText", { fg = p.bright_fg, bg = p.selection })

-- treesitter (groups not listed link to the core groups above by default)
set("@comment", { fg = p.dark_fg })
set("@string", { fg = p.green })
set("@number", { fg = p.bright_yellow })
set("@boolean", { fg = p.bright_yellow })
set("@constant", { fg = p.orange })
set("@function", { fg = p.accent })
set("@keyword", { fg = p.magenta })
set("@type", { fg = p.yellow })
set("@property", { fg = p.light_fg })
set("@variable", { fg = p.fg })
set("@variable.parameter", { fg = p.light_fg })
set("@operator", { fg = p.cyan })
set("@punctuation.bracket", { fg = p.dark_fg })
set("@punctuation.delimiter", { fg = p.dark_fg })
set("@tag", { fg = p.accent })
set("@tag.attribute", { fg = p.yellow })

-- built-in terminal (matches the terminal palette)
local term = {
	p.darker_bg, p.red, p.green, p.yellow, p.blue, p.magenta, p.cyan, p.fg,
	p.muted, p.bright_red, p.bright_green, p.bright_yellow, p.bright_blue, p.bright_magenta, p.bright_cyan, p.bright_fg,
}
for i, color in ipairs(term) do
	vim.g["terminal_color_" .. (i - 1)] = color
end

-- let consumers react as if a colorscheme had been loaded
vim.api.nvim_exec_autocmds("ColorScheme", { pattern = "osaka-jade" })
