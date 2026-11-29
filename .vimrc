" プラグインなしの最小構成（ちょっとした編集用）
set encoding=utf-8
set fenc=utf-8
set autoread
set hidden
set scrolloff=10
set noswapfile
set nobackup
set nowritebackup
set mouse=a
set number
set cursorline
set autoindent
set breakindent
set splitbelow
set splitright
set laststatus=2
set list
set listchars=tab:>-,extends:»,precedes:«,nbsp:%,trail:-
set clipboard^=unnamed,unnamedplus
set whichwrap=b,s,h,l,<,>,~,[,]
set shiftwidth=2
set tabstop=4
set expandtab
set hlsearch
set incsearch
set ignorecase
set smartcase
set undodir=~/.vim/undo
set undofile
set grepprg=rg\ --vimgrep\ --hidden
filetype plugin indent on
syntax enable

let g:mapleader = "\<space>"

nnoremap ZZ <Nop>
nnoremap ZQ <Nop>
nnoremap Q <Nop>
nnoremap Y y$
noremap ; :
inoremap <C-j> <Esc>
inoremap <C-b> <Left>
inoremap <C-f> <Right>
inoremap <C-a> <C-o>^
inoremap <C-e> <C-o>$
cnoremap <C-f> <Right>
cnoremap <C-b> <Left>
cnoremap <C-a> <C-b>
nnoremap j gj
nnoremap k gk
nnoremap x "_x
xnoremap p "_dP
nnoremap <C-s> :w<CR>
nnoremap <silent> <Esc><Esc> :nohlsearch<CR><C-l>
vnoremap < <gv
vnoremap > >gv
nnoremap <C-y> <C-^>
nnoremap sg :<C-u>%s/\v//g<Left><Left><Left>
vnoremap sg :s/\v//g<Left><Left><Left>
tnoremap <silent> <C-j> <C-\><C-n>

" 組み込みのファイラ(netrw)
noremap - :Explore<CR>
let g:netrw_banner = 0

augroup my_vimrc
  autocmd!
  autocmd BufEnter * setlocal formatoptions-=r formatoptions-=o
  autocmd QuickFixCmdPost [^l]* nested cwindow
augroup END

if has('nvim')
  colorscheme default
  set background=light
endif
