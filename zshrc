# .zshrc - MAIN BRANCH
# Main branch dotfiles - production style

# History settings
HISTSIZE=10000
SAVEHIST=20000
HISTFILE=~/.zsh_history
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS

# Prompt - Blue/Green production style
PROMPT='%F{blue}%n@%m%f:%F{green}%~%f$ '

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

# Load local zshrc if exists
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local
