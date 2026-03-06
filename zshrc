# .zshrc - DEVELOP BRANCH
# Develop branch dotfiles - development style

# History settings
HISTSIZE=10000
SAVEHIST=20000
HISTFILE=~/.zsh_history
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS

# Prompt - Yellow/Magenta development style
PROMPT='%F{yellow}%n@%m%f:%F{magenta}%~%f$ '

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

# Load local zshrc if exists
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local
