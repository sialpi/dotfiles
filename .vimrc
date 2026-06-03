set number              " numeri di riga
set relativenumber      " numeri relativi (comodissimi)
set tabstop=4
set shiftwidth=4
set noexpandtab         "   tab != spazi
set showcmd
set showmode
set wildmenu
set incsearch
set hlsearch
set ignorecase
set smartcase
set autoindent
set ruler
set clipboard=unnamedplus
syntax on
filetype plugin indent on
colorscheme desert

" to select an area to indent without deselecting after <>
vnoremap < <gv
vnoremap > >gv
