" vim: ts=2

set background=dark
hi clear

if exists("syntax_on")
	syntax reset
endif

let g:colors_name = "jibilol"

set fillchars=stl:\ ,stlnc:\ ,vert:│,fold:\ 
set listchars=tab:\ \ ,trail:░,extends:»,precedes:«
set list
set cursorline

set hlsearch

" vim colors
hi ColorColumn	ctermfg=none	ctermbg=none			cterm=none guifg=NONE guibg=NONE gui=none
hi Conceal			ctermfg=none	ctermbg=none			cterm=none guifg=NONE guibg=NONE gui=none
hi CursorLine		ctermfg=none	ctermbg=233				cterm=none guifg=NONE guibg=#121212 gui=none
hi Directory		ctermfg=42		ctermbg=none			cterm=none guifg=#00d787 guibg=NONE gui=none
hi ErrorMsg			ctermfg=black	ctermbg=darkred		cterm=none guifg=#000000 guibg=#d70000 gui=none
hi VertSplit		ctermfg=26		ctermbg=none			cterm=none guifg=#005fd7 guibg=NONE gui=none
hi IncSearch		ctermfg=black	ctermbg=lightblue	cterm=none guifg=#000000 guibg=#0087d7 gui=none
hi LineNr				ctermfg=238		ctermbg=none			cterm=none guifg=#444444 guibg=NONE gui=none
hi MatchParen		ctermfg=black	ctermbg=26				cterm=none guifg=#000000 guibg=#005fd7 gui=none
hi ModeMsg			ctermfg=none	ctermbg=none			cterm=bold guifg=NONE guibg=NONE gui=bold
hi NonText			ctermfg=gray	ctermbg=none			cterm=none guifg=#d0d0d0 guibg=NONE gui=none
hi Normal				ctermfg=251		ctermbg=none			cterm=none guifg=#c6c6c6 guibg=NONE gui=none
hi Question			ctermfg=none	ctermbg=none			cterm=none guifg=NONE guibg=NONE gui=none
hi Search				ctermfg=none	ctermbg=none			cterm=none guifg=NONE guibg=NONE gui=none
hi StatusLine		ctermfg=26		ctermbg=none			cterm=none guifg=#005fd7 guibg=NONE gui=none
hi StatusLineNC	ctermfg=26		ctermbg=black			cterm=none guifg=#005fd7 guibg=#000000 gui=none
hi TabLine			ctermfg=26		ctermbg=none			cterm=underline guifg=#005fd7 guibg=NONE gui=underline
hi TabLineFill	ctermfg=26		ctermbg=none			cterm=underline guifg=#005fd7 guibg=NONE gui=underline
hi TabLineSel		ctermfg=white	ctermbg=26				cterm=bold guifg=#ffffff guibg=#005fd7 gui=bold
hi Title				ctermfg=none	ctermbg=none			cterm=none guifg=NONE guibg=NONE gui=none
hi Visual				ctermfg=none	ctermbg=244				cterm=none guifg=NONE guibg=#808080 gui=none
hi WarningMsg		ctermfg=none	ctermbg=none			cterm=none guifg=NONE guibg=NONE gui=none
hi WildMenu			ctermfg=white	ctermbg=black			cterm=none guifg=#ffffff guibg=#000000 gui=none

hi CursorLineNr	ctermfg=gray	ctermbg=233		cterm=none guifg=#d0d0d0 guibg=#121212 gui=none

" syntax
hi Comment			ctermfg=darkgray		ctermbg=none			cterm=none guifg=#505050 guibg=NONE gui=none
hi Constant			ctermfg=32					ctermbg=none			cterm=none guifg=#0087d7 guibg=NONE gui=none
hi! link String Constant
hi! link @string String
hi Identifier		ctermfg=32					ctermbg=none			cterm=none guifg=#0087d7 guibg=NONE gui=none
hi Function			ctermfg=none				ctermbg=none			cterm=none guifg=NONE guibg=NONE gui=none
hi Statement		ctermfg=white				ctermbg=none			cterm=bold guifg=#ffffff guibg=NONE gui=bold
hi PreProc			ctermfg=white				ctermbg=none			cterm=none guifg=#ffffff guibg=NONE gui=none
hi Type					ctermfg=26					ctermbg=none			cterm=none guifg=#005fd7 guibg=NONE gui=none
hi Special			ctermfg=26					ctermbg=none			cterm=none guifg=#005fd7 guibg=NONE gui=none
hi Error				ctermfg=white				ctermbg=darkred		cterm=bold guifg=#ffffff guibg=#d70000 gui=bold
hi Todo					ctermfg=197					ctermbg=none			cterm=bold guifg=#ff005f guibg=NONE gui=bold
hi SpecialChar	ctermfg=32					ctermbg=none			cterm=bold guifg=#0087d7 guibg=NONE gui=bold

hi SignColumn      ctermbg=232 guibg=#080808

" GitGutter
hi GitGutterAdd    ctermbg=232 ctermfg=green guibg=#080808 guifg=#00d75f
hi GitGutterChange ctermbg=232 ctermfg=yellow guibg=#080808 guifg=#d7d700
hi GitGutterDelete ctermbg=232 ctermfg=red guibg=#080808 guifg=#ff0000

hi elixirDocString	ctermfg=240	ctermbg=none			cterm=bold guifg=#585858 guibg=NONE gui=bold

autocmd Filetype elixir hi def ElixirDocAttr ctermfg=240 guifg=#585858
autocmd Filetype elixir match ElixirDocAttr /@doc /
"

"highlight MyGroup ctermfg=green
"match MyGroup /tcp_conn_t/
