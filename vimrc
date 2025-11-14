 " ----------------------------- Vundle Start -----------------------------
set nocompatible
filetype off
set rtp+=~/.vim/bundle/Vundle.vim
 
call vundle#begin()
"set fdm=syntax "折叠代码
 
Plugin 'VundleVim/Vundle.vim' "插件管理
Plugin 'nanotech/jellybeans.vim' "颜色主题
Plugin 'fatih/vim-go' "go插件
Plugin 'Blackrush/vim-gocode' "代码提示
Plugin 'majutsushi/tagbar'
"Plugin 'Shougo/neocomplcache.vim' "按.自动补全
Plugin 'bling/vim-airline' "状态栏
"Plugin 'Shougo/neocomplete'
Plugin 'vim-syntastic/syntastic'
Plugin 'vim-scripts/javacomplete'
"Plugin 'python-mode/python-mode'
Plugin 'davidhalter/jedi-vim'
Plugin 'konfekt/fastfold'
Plugin 'scrooloose/nerdtree' "分屏插件
Plugin 'kien/ctrlp.vim' "文件搜索，打开最近的文件
Plugin 'Yggdroot/indentLine' "用于在每一缩进级别显示用空格缩进的代码的细竖线。
"这个插件提供了以下映射，允许您在Vim窗格和tmux分割之间无缝移动。<ctrl-h> =>
"<ctrl-h> => Left 向左分屏移动
"<ctrl-j> => Down 向下分屏移动
"<ctrl-k> => Up 下上分屏移动
"<ctrl-l> => Right 向右分屏移动
"<ctrl-\> => Previous split 回到前一个分屏
Plugin 'christoomey/vim-tmux-navigator' "快捷键，这个插件是对Mislav Marohnić的tmux-navigator配置的重新包装。当与一组tmux键绑定相结合时，该插件将允许您使用一致的热键集在vim和tmux分割之间无缝导航。
" 安装 coc.nvim
"Plugin 'neoclide/coc.nvim', {'branch': 'release'}
"代码补全插件和跳转插件
Plugin 'ycm-core/YouCompleteMe'
Plugin 'wfxr/protobuf.vim' "proto语法高亮和缩进插件
"Plugin 'jmcantrell/vim-virtualenv'

call vundle#end()
filetype plugin indent on
" ----------------------------- Vundle End   -----------------------------
"set bg=light
colorscheme jellybeans

"-------------------------------基础配置------------------------
set nu           "显示行号 set number
syntax on        "语法高亮
set autoindent   "自动对齐
set smartindent  "智能缩减
set shiftwidth=4
set tabstop=4 "设置table缩进数
set history=500 "保留历史记录
set backspace=2 "设置退格键可用
set autoread
set t_Co=256 "设置vim支持256种颜色
filetype on "打开文件显示功能
set nocp "关闭vi模式
set foldmethod=indent
set splitright "设置分屏在右边打开
set splitbelow

" 状态栏
set statusline+=%#warningmsg#
set statusline+=%{SyntasticStatuslineFlag()}
set statusline+=%*

" coc.nvim 基础配置
set hidden
set updatetime=300
"set shortmess+=c
set signcolumn=yes
set pumheight=30 
hi CocMenuSel ctermbg=237 guibg=#13354A
"设置coc.nvim补全确认为enter键
inoremap <silent><expr> <CR> pumvisible() ? coc#_select_confirm() : "\<CR>"
"set laststatus=2      " 总是显示状态栏
"highlight StatusLine cterm=bold ctermfg=yellow ctermbg=blue
" " 获取当前路径，将$HOME转化为~
"function! CurDir()
"         let curdir = substitute(getcwd(), $HOME, "~", "g")
"                 return curdir
"                 endfunction
"                 set statusline=[%n]\ %f%m%r%h\ \|\ \ pwd:\ %{CurDir()}\ \
"                 \|%=\|\ %l,%c\ %p%%\ \|\
"                 ascii=%b,hex=%b%{((&fenc==\"\")?\"\":\"\ \|\ \".&fenc)}\ \|\
"                 %{$USER}\ @\ %{hostname()}\
"set showmatch "高亮显示匹配的括号

"neocomplache config
"set completeopt-=preview
let g:neocomplete#enable_at_startup = 1 "打开vim自动加载补全插件
let g:go_fmt_command = "goimports" "打开vim自动加载goimports插件
"let g:neocomplcache#enable_at_startup = 2
"let g:neocomplcache_force_overwrite_completefunc = 1
"-------------------------go的高亮配置----------------------
let g:go_disable_autoinstall = 0
"let g:go_highlight_functions = 1
"let g:go_highlight_methods = 1
"let g:go_highlight_structs = 1
"let g:go_highlight_operators = 1
map <F9> :set paste<CR>
map <F10> :set nopaste<CR>
imap <F9> <C-O>:set paste<CR>
imap <F10> <nop>
set pastetoggle=<F10>

let mapleader=","

"设置快捷键,r --> go run vim-go提供的映射关系
au FileType go nmap <leader>r <Plug>(go-run)
"设置快捷键,b --> go build
au FileType go nmap <leader>b <Plug>(go-build)
"设置快捷键,t --> go test
au FileType go nmap <leader>t <Plug>(go-test)

"显示最近打开的文件
"nmap <C-h> <C-w><h><CR>

"设置F5键宏
map <F5> :call CompileRunGcc()<CR>
func! CompileRunGcc()
	exec "w"
	if &filetype == 'go'
		"exec "! go build %<"
		exec "!time go run %"
	endif
endfunc

"文件跳转自动刷新COC
"autocmd BufEnter * if &filetype ==# 'go' | silent! CocRefresh | endif
"autocmd User CocErrorChange call s:handle_range_error()
"
"function! s:handle_range_error() abort
"  if get(g:, 'coc_last_error', '') =~# 'pos.*not in range'
"    call coc#rpc#notify('updateBuffer', [bufnr('%'), getbufline('%', 1, '$')])
"  endif
"endfunction
"let g:ycm_global_ycm_extra_conf='~/.vim/.ycm_extra_conf.py'
" 开启 YCM 基于标签引擎
let g:ycm_collect_identifiers_from_tags_files=1
" 从第2个键入字符就开始罗列匹配项
let g:ycm_min_num_of_chars_for_completion=2
" 禁止缓存匹配项,每次都重新生成匹配项
let g:ycm_cache_omnifunc=0
" 语法关键字补全
let g:ycm_seed_identifiers_with_syntax=1

"启动对go的支持
let g:ycm_global_ycm_extra_conf = '~/.vim/.ycm_extra_conf.py'
"let g:ycm_filetype_whitelist = { 'go': 1 }
"let g:ycm_collect_identifiers_from_tags_files = 1
let g:ycm_min_num_of_chars_for_completion = 2
let g:ycm_semantic_triggers = {
  \ 'go': ['.', '::', '->']
  \ }
let g:ycm_auto_hover = ''      " 关闭自动悬停提示
"let g:ycm_show_diagnostics_ui = 0  " 关闭诊断信息显示
"let g:ycm_enable_diagnostic_signs = 0  " 关闭行号旁标记
"配置youcomplete在python文件中的跳转快捷键为ctrl+]
autocmd FileType python nmap <buffer> <C-]> :YcmCompleter GoTo<CR>


