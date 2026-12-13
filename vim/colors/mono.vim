hi clear
if exists('syntax_on')
  syntax reset
endif
set background=dark
let g:colors_name = 'mono'

function! s:Mono() abort
  for g in getcompletion('', 'highlight')
    exe 'silent! hi! link ' . g . ' NONE'
    exe 'silent! hi! ' . g . ' term=NONE cterm=NONE ctermfg=NONE ctermbg=NONE gui=NONE guifg=NONE guibg=NONE guisp=NONE'
  endfor

  hi Normal       ctermfg=NONE ctermbg=NONE guifg=#ffffff guibg=#000000

  let l:rev  = ['StatusLine', 'TabLine', 'TabLineFill', 'Pmenu', 'PmenuSbar',
        \ 'Visual', 'Search', 'CurSearch', 'IncSearch', 'ErrorMsg', 'Error',
        \ 'DiffAdd', 'DiffDelete', 'Folded', 'ColorColumn', 'WildMenu',
        \ 'QuickFixLine', 'CocInlayHint', 'CocFloating', 'NormalFloat', 'Cursor']
  let l:bold = ['CursorLineNr', 'Title', 'Todo', 'WarningMsg', 'ModeMsg',
        \ 'MoreMsg', 'Question', 'Directory', 'PmenuSel', 'TabLineSel']
  let l:und  = ['MatchParen', 'SpellBad', 'SpellCap', 'SpellRare', 'SpellLocal',
        \ 'DiffChange', 'DiffText', 'Underlined', 'CocErrorHighlight',
        \ 'CocWarningHighlight', 'ALEError', 'ALEWarning']

  for g in l:rev
    exe 'silent! hi! ' . g . ' cterm=reverse gui=reverse'
  endfor
  for g in l:bold
    exe 'silent! hi! ' . g . ' cterm=bold gui=bold'
  endfor
  for g in l:und
    exe 'silent! hi! ' . g . ' cterm=underline gui=underline'
  endfor

  hi StatusLineNC cterm=reverse gui=reverse
  hi VertSplit    cterm=reverse gui=reverse
  hi PmenuThumb   cterm=NONE    gui=NONE
endfunction

call s:Mono()

augroup mono_colors
  autocmd!
  autocmd VimEnter * if get(g:, 'colors_name', '') ==# 'mono' | call s:Mono() | endif
augroup END
