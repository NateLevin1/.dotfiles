# ----- Nate Levin's ZSH dotfile. -----

autoload -U colors && colors # Allow colors

# -- PROMPT
# prompt git info: https://arjanvandergaag.nl/blog/customize-zsh-prompt-with-vcs-info.html
autoload -Uz vcs_info
precmd() {
    : $RANDOM; 
    vcs_info
}
zstyle ':vcs_info:git:*' formats 'git:%r/%S ߂ %b '

setopt PROMPT_SUBST
PROMPT='%(?.%B%F{28}✓%f%b.%F{red}𐄂%f) %1~ ${vcs_info_msg_0_}%(!.#.$) '

# -- ALIASES
alias py="python3"
alias sizeof="du -sh "
alias sshieg="ssh -i /Users/sharondlevin/.ssh/iegwebapp root@23.160.193.63"
alias hist="history -D - 0 | less +G"
alias ql="qlmanage -p "
alias takuan="/Users/sharondlevin/Documents/assip-su23/takuan/takuan.sh"
alias gh-view="gh repo view --web"
alias gh-web="gh-view"
alias yt-wav="yt-dlp --extract-audio --audio-format wav"
alias gsa="git stash --include-untracked"
alias gsp="git stash pop"
alias gch="git checkout -b "
alias reveal="open -R "

# -- FIXES
# - Fix Homebrew Apple silicon PATH issue
# - Fix MySQL
# - Allow CCache use
export PATH=$HOME/bin:/opt/homebrew/bin:/opt/homebrew/sbin:/usr/local/bin:/usr/local/mysql/bin:/opt/homebrew/opt/ccache/libexec:$PATH

# allow command timing to be viewed using history -D
setopt inc_append_history_time

# -- FUNCTIONS
fpath=( ~/.zshfuncs "${fpath[@]}" )
autoload -Uz randfile
autoload -Uz riglet
autoload -Uz startup
autoload -Uz setjv
autoload -Uz whatson
autoload -Uz killon
setjv 21

# -- STARTUP
startup

# bun completions
# [ -s "/Users/sharondlevin/.bun/_bun" ] && source "/Users/sharondlevin/.bun/_bun"

# Bun
export BUN_INSTALL="/Users/sharondlevin/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# Postgres
export PATH="/Library/PostgreSQL/14/bin:$PATH"

# Ruby
eval "$(rbenv init -)"

export PUPPETEER_SKIP_CHROMIUM_DOWNLOAD=true
export PUPPETEER_EXECUTABLE_PATH=`which chromium`

# Daikon
# below is what it should be, but we have to use custom version for dev
# export DAIKONDIR=/Users/sharondlevin/Documents/assip-su23/daikon/daikon-5.8.16
export DAIKONDIR=/Users/sharondlevin/Documents/assip-su23/daikon/daikon
source $DAIKONDIR/scripts/daikon.bashrc

# Android
export ANDROID_HOME="$HOME/Library/Android/sdk"
export PATH="$ANDROID_HOME/tools:$ANDROID_HOME/tools/bin:$ANDROID_HOME/platform-tools:$PATH"

# hype.supply
alias i-yt-dlp='OUTPUT_DIR="$(pwd)" bun "/Users/sharondlevin/Documents/VS Code Git Repositories/hype.supply/scripts/interactive-yt-dlp.js"'

export PATH="$PATH:/Users/nlevin/.local/bin"

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/opt/homebrew/Caskroom/miniconda/base/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/opt/homebrew/Caskroom/miniconda/base/etc/profile.d/conda.sh" ]; then
        . "/opt/homebrew/Caskroom/miniconda/base/etc/profile.d/conda.sh"
    else
        export PATH="/opt/homebrew/Caskroom/miniconda/base/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<
