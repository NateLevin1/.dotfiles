syntax on

set number relativenumber	""# Show line numbers in hybrid
""# Highlight line numbers differently
set cursorline
highlight LineNr ctermfg=grey
highlight CursorLineNr ctermfg=red cterm=NONE
highlight CursorLine cterm=NONE
set linebreak	""# Break lines at word (requires Wrap lines)
set showbreak=+++	""# Wrap-broken line prefix
set textwidth=100	""# Line wrap (number of cols)
set showmatch	""# Highlight matching brace
set visualbell	""# Use visual bell (no beeping)
 
set hlsearch	""# Highlight all search results
set smartcase	""# Enable smart-case search
set ignorecase	""# Always case-insensitive
set incsearch	""# Searches for strings incrementally
 
set autoindent	""# Auto-indent new lines
set cindent	""# Use 'C' style program indenting
set shiftwidth=4	""# Number of auto-indent spaces
set smartindent	""# Enable smart-indent
set smarttab	""# Enable smart-tabs
set softtabstop=4	""# Number of spaces per Tab
 
set ruler	""# Show row and column ruler information
 
set undolevels=750	""# Number of undo levels
set backspace=indent,eol,start	""# Backspace behaviour
