call plug#begin('~/.vim/plugged')

" Fuzzy file search
Plug 'junegunn/fzf'
Plug 'junegunn/fzf.vim'
Plug 'ojroques/vim-oscyank'
Plug 'morhetz/gruvbox'
Plug 'dense-analysis/ale'
call plug#end()

" Enable ALE for Python with flake8
let g:ale_linters = {'python': ['flake8']}
let g:ale_python_flake8_options = '--max-line-length=100'

" Basic configuration
set termguicolors
syntax on
set background=dark " or light
colorscheme gruvbox

let g:oscyank_term = 'default'
autocmd TextYankPost * if v:event.operator is 'y' && v:event.regname is '' | execute 'OSCYankRegister "' | endif

" Optional: map <Space>p to fuzzy find files
let mapleader = "\<Space>"
nnoremap <leader>p :Files<CR>
nnoremap <leader>b :Buffers<CR>
nnoremap <Esc><Esc> :nohlsearch<CR>

" Enable line numbers
set number

" Enable syntax highlighting
syntax on

" Set tabstop and shiftwidth for C++ indenting
set tabstop=2
set shiftwidth=2
set expandtab

" Enable auto-indenting
set smartindent
set autoindent

" Show matching brackets
set showmatch

" Highlight current line
set cursorline

" Set encoding to UTF-8
set encoding=utf-8
set fileencoding=utf-8

" Enable mouse mode
set mouse=r

" Clipboard settings to make copy-paste easier
set clipboard=unnamedplus

" Set up Vim as a C++ IDE
filetype plugin on
filetype indent on

" Map keys for quick saving
nnoremap <C-s> :w<CR>
inoremap <C-s> <Esc>:w<CR>a

" Integrating with system clipboard for easy copy-paste
" Use CTRL-C for copy, CTRL-V for paste in normal and insert mode
if has('win32') || has('win64')
  vmap <C-c> "+y
  nmap <C-c> "+y
  imap <C-v> <C-r>+
  nmap <C-v> "+gP
else
  vmap <C-c> "*y
  nmap <C-c> "*y
  imap <C-v> <C-r>*
  nmap <C-v> "*gP
endif

" C++ specific settings
au BufRead,BufNewFile *.cpp,*.h,*.hpp set filetype=cpp

" Set the compiler to use and enable error highlighting
set makeprg=g++
set errorformat=%f:%l:%c:%m
set hlsearch
" Navigate visual lines instead of logical lines (helpful for wrapped lines)
nnoremap j gj
nnoremap k gk
