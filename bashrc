# .bashrc - DEVELOP BRANCH
# Develop branch dotfiles - development style

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# History settings
HISTSIZE=10000
HISTFILESIZE=20000
shopt -s histappend

# Prompt - Yellow/Magenta development style
PS1='\[\033[01;33m\]\u@\h\[\033[00m\]:\[\033[01;35m\]\w\[\033[00m\]\$ '

# Aliases - Develop Branch (more verbose/debugging focused)
alias ll='ls -lah --color=auto'
alias la='ls -A'
alias grep='grep --color=auto'
alias df='df -h'
alias free='free -h'
alias watch='watch -n1'

# Git aliases - develop has more debugging
alias gs='git status -sb'
alias gd='git diff --color-words'
alias gl='git log --oneline --graph --all'
alias gshow='git show --stat'

# Dev helpers
alias ports='netstat -tulanp'
alias myip='curl -s ifconfig.me'

# Marker for testing
echo "🟡 DEVELOP branch dotfiles loaded"
echo "   Development environment active"

# Load local bashrc if exists
[[ -f ~/.bashrc.local ]] && source ~/.bashrc.local
