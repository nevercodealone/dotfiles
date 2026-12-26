" To install vim-plug, run the following command:
" curl -fLo ~/.vim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim

" After adding coc.nvim, run the following command in Vim to install extensions:
" :CocInstall coc-json coc-tsserver coc-html coc-css

" Initialize plugin manager
call plug#begin(has('nvim') ? stdpath('data') . '/plugged' : '~/.vim/plugged')

" Declare the list of plugins.
Plug 'preservim/nerdtree'
Plug 'pangloss/vim-javascript'
Plug 'leafgarland/typescript-vim'
Plug 'lifepillar/vim-solarized8'
Plug 'neoclide/coc.nvim', {'branch': 'release'}
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'
Plug 'tpope/vim-fugitive'

" End of plugin declaration
call plug#end()

" General Vim settings
set tabstop=4
set shiftwidth=4
set expandtab
syntax on
set termguicolors
set background=dark
colorscheme solarized8
set number
set rnu
set mouse=a
" use system clipboard (unnamedplus for Linux, unnamed for Mac)
set clipboard=unnamedplus

set encoding=utf-8
set spell
set spelllang=en
set autoindent
set smartindent

" Auto-reload files changed externally (AI tools, etc.)
set autoread
augroup auto_checktime
  autocmd!
  autocmd FocusGained,BufEnter * checktime
augroup END

let NERDTreeShowHidden=1

" coc.nvim settings
" Format on save with Prettier (uses project config)
autocmd BufWritePre *.js,*.jsx,*.ts,*.tsx,*.css,*.scss,*.json,*.html,*.md,*.yaml,*.yml silent! call CocAction('runCommand', 'prettier.formatFile')

set nobackup
set nowritebackup
set updatetime=300
set signcolumn=yes

" Always show the status line with file path and cursor position
set laststatus=2
set statusline=%f\ %m%r%=%l:%c\ \ %p%%\

" Leader
let mapleader = ","

" Cursor shape settings
let &t_SI = "\e[5 q"  " Cursor shape in Insert mode
let &t_SR = "\e[4 q"  " Cursor shape in Replace mode
let &t_EI = "\e[2 q"  " Cursor shape in Normal mode

" Toggle cursor line on entering and leaving insert mode
autocmd InsertEnter,InsertLeave * set cul!

" Save
nnoremap <C-s> :w<CR>

" Use tab for trigger completion with characters ahead and navigate
inoremap <silent><expr> <TAB> pumvisible() ? "\<C-n>" : "\<TAB>"
inoremap <expr><S-TAB> pumvisible() ? "\<C-p>" : "\<C-h>"

" Use <CR> to confirm completion, `<C-g>u` means break undo chain at current position.
inoremap <expr> <CR> pumvisible() ? coc#_select_confirm() : "\<C-g>u\<CR>\<c-r>=coc#on_enter()\<CR>"

" Fuzzy finder
nnoremap ff :Files<CR>
" Show each text match as two lines: file path on top, matching text below
let g:fzf_vim = get(g:, 'fzf_vim', {})
let g:fzf_vim.grep_multi_line = 1
" Search text in all files (ripgrep)
nnoremap fg :Rg<CR>
" Search for the word under the cursor
nnoremap <leader>fg :Rg <C-r><C-w><CR>
nnoremap <leader>w :w!<CR>


nnoremap <C-t> :NERDTreeToggle<CR>

" coc.nvim key mappings
nmap <silent> [g <Plug>(coc-diagnostic-prev)
nmap <silent> ]g <Plug>(coc-diagnostic-next)
nmap <silent> gd <Plug>(coc-definition)
nmap <silent> gy <Plug>(coc-type-definition)
nmap <silent> gi <Plug>(coc-implementation)
nmap <silent> gr <Plug>(coc-references)
nmap <leader>rn <Plug>(coc-rename)
nnoremap <silent> K :call ShowDocumentation()<CR>
autocmd CursorHold * silent call CocActionAsync('highlight')

" Function to show documentation
function! ShowDocumentation()
  if CocAction('hasProvider', 'hover')
    call CocActionAsync('doHover')
  else
    call feedkeys('K', 'in')
  endif
endfunction

" End of file

