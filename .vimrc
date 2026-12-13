" Plugins

call plug#begin('~/.vim/plugged')
Plug 'dense-analysis/ale'
Plug 'neoclide/coc.nvim', { 'branch': 'release' }
Plug 'tpope/vim-commentary'
Plug 'tpope/vim-fugitive'
Plug 'vim-fuzzbox/fuzzbox.vim'
call plug#end()

let mapleader = ","

" General

set history=1000
set updatetime=200
set autoread
set backspace=eol,start,indent
set belloff=all
set nobackup nowritebackup noswapfile
set path=**

set regexpengine=0
set synmaxcol=200
set redrawtime=10000
set lazyredraw

" Look

colorscheme mono
set number relativenumber
set cursorline
set showcmd
set showmatch
set wildmenu

set laststatus=2
set statusline=\ %F%m%r%h\ %w\ \ Line:\ %l/%L\ \ Col:\ %c

" Search

set ignorecase smartcase
set hlsearch incsearch

" Indentation

set tabstop=4 shiftwidth=4 softtabstop=4
set autoindent smartindent

" Autocommands

augroup vimrc
  autocmd!

  autocmd FocusGained,BufEnter * silent! checktime

  autocmd BufReadPost *
        \ if line("'\"") > 1 && line("'\"") <= line("$") |
        \   exe "normal! g'\"" |
        \ endif

  autocmd BufWritePre *.js,*.jsx,*.ts,*.tsx,*.c,*.cpp,*.h,*.hpp
        \ let s:view = winsaveview() |
        \ keeppatterns %s/\s\+$//e |
        \ call winrestview(s:view)

  autocmd BufReadPre * if getfsize(expand("%")) > 1000000 | syntax off | endif

  autocmd FileType c,cpp setlocal tabstop=8 shiftwidth=8 softtabstop=8 commentstring=//\ %s
  autocmd FileType javascript,javascriptreact,typescript,typescriptreact,
        \html,css,scss,json,jsonc,vue,svelte
        \ setlocal expandtab tabstop=2 shiftwidth=2 softtabstop=2

  autocmd User FuzzboxOpened call s:CompactFuzzbox()
augroup END

" Mappings

nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

nnoremap <leader>l  :bnext<CR>
nnoremap <leader>h  :bprevious<CR>
nnoremap <leader>bd :bdelete<CR>

nnoremap <silent> <leader>ff :FuzzyFilesRoot<CR>
nnoremap <silent> <leader>fg :FuzzyGrepRoot<CR>
nnoremap <silent> <leader>fw :FuzzyGrepRoot <C-r><C-w><CR>
nnoremap <silent> <leader>fb :FuzzyBuffers<CR>
nnoremap <silent> <leader>fr :FuzzyMruRoot<CR>
nnoremap <silent> <leader>fi :FuzzyInBuffer<CR>
nnoremap <silent> <leader>fh :FuzzyHelp<CR>
nnoremap <silent> <leader>fp :FuzzyPrevious<CR>

nnoremap gd :ALEGoToDefinition<CR>
nmap <silent><nowait> gr <Plug>(coc-references)
nnoremap <silent> K :call <SID>ShowDocumentation()<CR>

nnoremap <silent><nowait><expr> <C-d> coc#float#has_scroll() ? coc#float#scroll(1) : "\<C-d>"
nnoremap <silent><nowait><expr> <C-u> coc#float#has_scroll() ? coc#float#scroll(0) : "\<C-u>"

" Plugin settings

let g:ale_linters = { 'c': ['clangd'], 'cpp': ['clangd'] }

let g:fuzzbox_mappings = 0
let g:fuzzbox_dropdown = 0
let g:fuzzbox_borderchars = repeat([' '], 8)
let g:fuzzbox_window_defaults = {
      \ 'width': 0.99,
      \ 'height': 0.3,
      \ 'yoffset': 0.68,
      \ 'preview': 0,
      \ }

" Functions

function! s:ShowDocumentation() abort
  if CocAction('hasProvider', 'hover')
    call CocActionAsync('doHover')
  else
    call feedkeys('K', 'in')
  endif
endfunction

function! s:CompactFuzzbox() abort
  let prompt_line = &lines - &cmdheight - 1
  let full_width = { 'col': 1, 'minwidth': &columns, 'maxwidth': &columns }

  for id in popup_list()
    let ft = getbufvar(winbufnr(id), '&filetype')

    if ft ==# 'fuzzbox_menu'
      let height = popup_getpos(id).core_height
      call popup_setoptions(id, { 'title': '', 'border': [1, 0, 0, 0] })
      call popup_move(id, extend({ 'line': prompt_line - height - 1 }, full_width))

    elseif ft ==# 'fuzzbox_prompt'
      call popup_setoptions(id, {
            \ 'title': '',
            \ 'border': [0, 0, 0, 0],
            \ 'padding': [0, 0, 0, 0],
            \ 'zindex': 1010,
            \ })
      call popup_move(id, extend({ 'line': prompt_line }, full_width))
    endif
  endfor
endfunction
