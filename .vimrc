set nocompatible
set number

syntax on

set tabstop=4
set shiftwidth=4
set expandtab

set autoindent
set smartindent

set cursorline

set mouse=a

set incsearch
set hlsearch

set encoding=utf-8
set fileencodings=utf-8,ucs-bom,gb18030,gbk,gb2312,cp936

filetype on
filetype plugin on
filetype indent on

nmap <F2> :w<CR>
nmap <F3> :q<CR>
nmap <F4> :wq<CR>
nmap <F5> :set number!<CR>
nmap <F6> :nohlsearch<CR>

set laststatus=2
set showmode
set wildmenu
set wildmode=list:longest,full
set backspace=indent,eol,start
