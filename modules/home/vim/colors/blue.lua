vim.o.background = "dark"
vim.cmd.colorscheme("default")

local highlights = {
	clear = {},
	ColorColumn = {},
	Conceal = {},
	CursorLine = { bg = "#121212" },
	Directory = { fg = "#00d787" },
	ErrorMsg = { fg = "#000000", bg = "#d70000" },
	VertSplit = { fg = "#005fd7" },
	IncSearch = { fg = "#000000", bg = "#0087d7" },
	LineNr = { fg = "#444444" },
	MatchParen = { fg = "#000000", bg = "#005fd7" },
	ModeMsg = { bold = true },
	NonText = { fg = "#d0d0d0" },
	Normal = { fg = "#c6c6c6" },
	Question = {},
	Search = {},
	StatusLine = { fg = "#005fd7" },
	StatusLineNC = { fg = "#005fd7", bg = "#000000" },
	TabLine = { fg = "#005fd7", underline = true },
	TabLineFill = { fg = "#005fd7", underline = true },
	TabLineSel = { fg = "#ffffff", bg = "#005fd7", bold = true },
	Title = {},
	Visual = { bg = "#808080" },
	WarningMsg = {},
	WildMenu = { fg = "#ffffff", bg = "#000000" },
	CursorLineNr = { fg = "#d0d0d0", bg = "#121212" },
	Comment = { fg = "#505050" },
	Constant = { fg = "#0087d7" },
	String = { link = "Constant" },
	["@string"] = { link = "String" },
	Identifier = { fg = "#0087d7" },
	Function = {},
	Statement = { fg = "#ffffff", bold = true },
	PreProc = { fg = "#ffffff" },
	Type = { fg = "#005fd7" },
	Special = { fg = "#005fd7" },
	Error = { fg = "#ffffff", bg = "#d70000", bold = true },
	Todo = { fg = "#ff005f", bold = true },
	SpecialChar = { fg = "#0087d7", bold = true },
	SignColumn = { bg = "#080808" },
}

for group, spec in pairs(highlights) do
	vim.api.nvim_set_hl(0, group, spec)
end

vim.g.colors_name = "blue"
