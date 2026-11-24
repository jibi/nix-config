local palette = require("config.palette")

vim.o.background = "dark"
vim.cmd.colorscheme("default")

local highlights = {
	CursorLine = { bg = palette.cursorline_gray },
	Directory = { fg = palette.green },
	ErrorMsg = { fg = palette.black, bg = palette.red },
	WinSeparator = { fg = palette.dark_blue },
	CurSearch = { fg = palette.black, bg = palette.light_blue },
	LineNr = { fg = palette.line_number_gray },
	MatchParen = { fg = palette.black, bg = palette.dark_blue },
	ModeMsg = { bold = true },
	NonText = { fg = palette.light_gray },
	NoiceFormatProgressDone = { fg = palette.white, bg = palette.light_blue },
	Normal = { fg = palette.foreground_gray },
	StatusLine = { fg = palette.dark_blue },
	StatusLineNC = { fg = palette.dark_blue, bg = palette.black },
	TabLine = { fg = palette.dark_blue, underline = true },
	TabLineSel = { fg = palette.white, bg = palette.dark_blue, bold = true },
	Visual = { bg = palette.selection_gray },
	WildMenu = { fg = palette.white, bg = palette.black },
	CursorLineNr = { fg = palette.light_gray, bg = palette.cursorline_gray },
	Comment = { fg = palette.comment_gray },
	Constant = { fg = palette.light_blue },
	String = { link = "Constant" },
	Identifier = { fg = palette.light_blue },
	Function = {},
	Statement = { fg = palette.white, bold = true },
	PreProc = { fg = palette.white },
	Type = { fg = palette.dark_blue },
	Special = { fg = palette.dark_blue },
	Error = { fg = palette.white, bg = palette.red, bold = true },
	Todo = { fg = palette.pink, bold = true },
	SpecialChar = { fg = palette.light_blue, bold = true },
	SignColumn = { bg = palette.gutter_gray },
}

for group, spec in pairs(highlights) do
	vim.api.nvim_set_hl(0, group, spec)
end

vim.g.colors_name = "blue"
