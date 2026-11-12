set shell=/bin/zsh

set nocp
call pathogen#infect()

"""
""" Swap files
"""
set swapfile
set dir=~/.vim-tmp

"""
""" Fuzzy search
"""
set rtp+=/usr/local/opt/fzf

filetype on
syntax on

""
"" Color scheme
""
colorscheme xcodelight
set termguicolors
set t_Co=256
let g:airline_theme='onehalfdark'
let g:airline#extensions#tabline#enabled = 1

""
"" Syntax highlighting
""

"" Enable jsx syntax on .js files too
let g:jsx_ext_required = 0

""
"" Layout
""
set number
set hidden
set history=100

""
"" Keys
""
let mapleader=","
set backspace=indent,eol,start

""
"" Code formatting
""
filetype indent on
set nowrap
set tabstop=2
set shiftwidth=2
set expandtab
set smartindent
set autoindent

"" Trim whitespaces on save
autocmd BufWritePre * :%s/\s\+$//e

""
"" Code navigation
""
set hlsearch
set showmatch
set cursorline

""
"" File navigation
""
set wildignore+=*.log,*.sql,*.cache,*/node_modules,*/documentation

" Shift-RIGHT is next buffer
noremap <S-right> :<C-U>bnext<CR>
inoremap <S-right> <C-\><C-N>:bnext<CR>
cnoremap <S-right> <C-C>:bnext<CR>

" SHIFT-LEFT is previous buffer
noremap <S-left> :<C-U>bprevious<CR>
inoremap <S-left> <C-\><C-N>:bprevious<CR>
cnoremap <S-left> <C-C>:bprevious<CR>

" Move between splits
nnoremap <C-J> <C-W><C-J>
nnoremap <C-K> <C-W><C-K>
nnoremap <C-L> <C-W><C-L>
nnoremap <C-H> <C-W><C-H>

" Open files in new buffers
noremap <C-T> :<C-U>enew<CR>

" Close buffer with ,q
nnoremap <Leader>q :bd<CR>

" Fuzzy search with ,t
nnoremap <Leader>t :Files<CR>

" Ag with \
nnoremap \ :Ag<CR>
