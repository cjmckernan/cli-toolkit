# ============================================================================
# Modern CLI Tools Configuration
# ============================================================================
#
# Tools configured:
#   - fzf (fuzzy finder)
#   - zoxide (smart cd)
#   - eza (modern ls)
#   - bat (better cat)
#   - fd (better find)
#   - lazygit (git TUI)
#   - delta (git diff viewer)
#   - btop (system monitor)
#   - tldr (quick help)

# fzf - Fuzzy finder
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# fzf configuration with bat preview
export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_DEFAULT_OPTS="--height 40% --layout=reverse --border --preview 'bat --color=always --style=numbers --line-range=:500 {}' --preview-window=right:60%"

# zoxide - Smart cd replacement
eval "$(zoxide init zsh)"

# Modern tool aliases
alias ls='eza --icons'
alias ll='eza -la --icons --git'
alias lt='eza --tree --icons --level=2'
alias cat='bat --style=plain --paging=never'
alias catp='bat'  # cat with pager for long files
alias find='fd'
alias lg='lazygit'

# Enhanced command aliases
alias tree='eza --tree --icons'
alias top='btop'

# Git aliases with delta
alias gd='git diff'
alias gds='git diff --staged'
alias gl='git log --oneline --graph --decorate'

# Quick command help
alias help='tldr'
