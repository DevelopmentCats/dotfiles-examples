# .bashrc - MAIN BRANCH
# Main branch dotfiles - production style

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# History settings
HISTSIZE=10000
HISTFILESIZE=20000
shopt -s histappend

# Prompt - Blue/Green production style
PS1='\[\033[01;34m\]\u@\h\[\033[00m\]:\[\033[01;32m\]\w\[\033[00m\]\$ '

# Aliases - Main Branch
alias ll='ls -lah'
alias grep='grep --color=auto'
alias df='df -h'
alias free='free -h'

# Git aliases
alias gs='git status'
alias gd='git diff'
alias gl='git log --oneline'

# Marker for testing
echo "🟢 MAIN branch dotfiles loaded"

# Load local bashrc if exists
[[ -f ~/.bashrc.local ]] && source ~/.bashrc.local
