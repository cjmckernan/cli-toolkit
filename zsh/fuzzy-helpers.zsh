# ============================================================================
# Fuzzy Finder Helper Functions
# Custom fzf-powered commands for enhanced productivity
# ============================================================================

# Fuzzy cd into any directory
fcd() {
    local dir
    dir=$(fd --type d --hidden --follow --exclude .git | fzf --preview 'eza --tree --level=1 --icons {}') && cd "$dir"
}

# Fuzzy open file in nvim
fv() {
    local file
    file=$(fzf --preview 'bat --color=always --style=numbers {}') && nvim "$file"
}

# Fuzzy search git branches and checkout
fgb() {
    local branch
    branch=$(git branch --all | grep -v HEAD | sed 's/.* //' | sed 's#remotes/[^/]*/##' | sort -u | fzf --preview 'git log --oneline --graph --date=short --color=always --pretty="format:%C(auto)%cd %h%d %s" {}') && git checkout "$branch"
}

# Fuzzy kill process
fkill() {
    local pid
    pid=$(ps -ef | sed 1d | fzf -m --preview 'echo {}' --preview-window=down:3:wrap | awk '{print $2}')
    if [ -n "$pid" ]; then
        echo "$pid" | xargs kill -9
    fi
}
