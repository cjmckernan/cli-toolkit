# Customization Guide

Learn how to customize CLI Toolkit to match your workflow and preferences.

## Table of Contents

- [Project Directory](#project-directory)
- [Split Behavior](#split-behavior)
- [fzf Configuration](#fzf-configuration)
- [Tool Aliases](#tool-aliases)
- [Keybindings](#keybindings)
- [Git Configuration](#git-configuration)
- [Adding New Commands](#adding-new-commands)

---

## Project Directory

### Change Default Projects Path

By default, `pf` and `pcd` look in `~/projects/`. To use a different directory:

**Edit `zsh/project-workflow.zsh`:**

```bash
# Find these lines in pf() and pcd() functions:
project=$(fd --type d --max-depth 1 . "$HOME/projects" --exec basename | \

# Change to your path:
project=$(fd --type d --max-depth 1 . "$HOME/my-code" --exec basename | \
```

### Support Multiple Project Directories

Create a custom function that searches multiple locations:

**Add to your `.zshrc`:**

```bash
pfall() {
    local project
    local dirs=(
        "$HOME/projects"
        "$HOME/work"
        "$HOME/personal"
    )

    project=$(fd --type d --max-depth 1 . "${dirs[@]}" --exec basename | \
        sort -u | \
        fzf --height 60% \
            --layout=reverse \
            --border \
            --prompt="Select Project: " \
            --preview "eza --tree --level=2 --icons {}")

    if [ -n "$project" ]; then
        # Find the full path
        for dir in "${dirs[@]}"; do
            if [ -d "$dir/$project" ]; then
                cd "$dir/$project"
                dev
                return
            fi
        done
    fi
}
```

---

## Split Behavior

### Change Default Split Direction

To make vertical splits the default:

**Method 1: Swap function names**

In `zsh/project-workflow.zsh`, swap the implementations of `dev` and `devh`.

**Method 2: Modify the function**

Edit the keystroke line in `dev()`:

```bash
# Change from:
keystroke "d" using {command down}  -- Horizontal

# To:
keystroke "d" using {command down, shift down}  -- Vertical
```

### Adjust Split Timing

If splits happen too fast or nvim isn't ready:

**Edit delays in `zsh/project-workflow.zsh`:**

```bash
# Increase nvim load time
delay 0.5  →  delay 1.0

# Increase split creation time
delay 0.3  →  delay 0.5
```

### Disable Auto-Launch Claude

Create a version that only opens nvim:

**Add to your `.zshrc`:**

```bash
devnvim() {
    local dir="${1:-.}"
    cd "$dir" || return
    nvim .
}
```

---

## fzf Configuration

### Change Preview Size

**Edit `zsh/modern-tools.zsh`:**

```bash
# Change from 60% to 50%
export FZF_DEFAULT_OPTS="... --preview-window=right:50%"

# Or move to bottom
export FZF_DEFAULT_OPTS="... --preview-window=down:40%"
```

### Change Preview Tool

Use different tool for preview:

```bash
# Use cat instead of bat (no colors)
export FZF_DEFAULT_OPTS="--preview 'cat {}'"

# Use head for first lines only
export FZF_DEFAULT_OPTS="--preview 'head -50 {}'"
```

### Add Custom fzf Theme

**Edit `zsh/modern-tools.zsh`:**

```bash
export FZF_DEFAULT_OPTS="
    --height 40%
    --layout=reverse
    --border
    --color=fg:#d0d0d0,bg:#1a1a1a,hl:#5f87af
    --color=fg+:#d0d0d0,bg+:#262626,hl+:#5fd7ff
    --color=info:#afaf87,prompt:#d7005f,pointer:#af5fff
    --preview 'bat --color=always --style=numbers --line-range=:500 {}'
    --preview-window=right:60%
"
```

### Change fzf Height

```bash
# Make it taller
export FZF_DEFAULT_OPTS="--height 80% ..."

# Make it fullscreen
export FZF_DEFAULT_OPTS="--height 100% ..."
```

---

## Tool Aliases

### Override Aliases

Don't like the defaults? Override them in your `.zshrc` after sourcing CLI Toolkit:

```bash
# Source CLI Toolkit first
source ~/projects/cli-toolkit/zsh/modern-tools.zsh

# Then override
alias ls='eza --icons --group-directories-first'
alias ll='eza -lah --git --icons'
alias cat='bat --theme=gruvbox'
```

### Add Your Own Aliases

**Add to your `.zshrc`:**

```bash
# Git shortcuts
alias gs='git status'
alias gp='git push'
alias gc='git commit'

# Directory shortcuts
alias work='cd ~/work'
alias dots='cd ~/dotfiles'

# Quick edits
alias zshrc='nvim ~/.zshrc'
alias vimrc='nvim ~/.config/nvim/init.lua'
```

### Remove Aliases

If you don't want certain aliases, comment them out in `zsh/modern-tools.zsh`:

```bash
# alias cat='bat --style=plain --paging=never'  # Commented out
```

---

## Keybindings

### Ghostty Navigation

Create vim-style split navigation:

**Add to `~/.config/ghostty/config`:**

```
keybind = cmd+h=goto_split:left
keybind = cmd+j=goto_split:bottom
keybind = cmd+k=goto_split:top
keybind = cmd+l=goto_split:right
```

### Custom fzf Keybindings

**Add to `zsh/modern-tools.zsh`:**

```bash
# Change Ctrl+T to Ctrl+F
export FZF_CTRL_T_OPTS="--bind 'ctrl-f:execute(echo {})'"

# Add preview toggle
export FZF_DEFAULT_OPTS="... --bind 'ctrl-p:toggle-preview'"

# Add file opener
export FZF_DEFAULT_OPTS="... --bind 'ctrl-o:execute(open {})'"
```

---

## Git Configuration

### Change Delta Theme

**Edit git config:**

```bash
git config --global delta.syntax-theme 'Dracula'
git config --global delta.syntax-theme 'GitHub'
git config --global delta.syntax-theme 'gruvbox-dark'
```

**See available themes:**
```bash
delta --list-syntax-themes
```

### Disable Side-by-Side Diff

```bash
git config --global delta.side-by-side false
```

### Change Delta Colors

```bash
git config --global delta.plus-style 'syntax "#003800"'
git config --global delta.minus-style 'syntax "#3f0001"'
```

### Add Git Aliases

**In your `.zshrc`:**

```bash
alias gaa='git add --all'
alias gcm='git commit -m'
alias gco='git checkout'
alias gb='git branch'
alias gst='git status -sb'
```

---

## Adding New Commands

### Add Project Template Creator

**Add to your `.zshrc`:**

```bash
newproj() {
    local name="$1"
    if [ -z "$name" ]; then
        echo "Usage: newproj <project-name>"
        return 1
    fi

    mkdir -p "$HOME/projects/$name"
    cd "$HOME/projects/$name"

    # Initialize
    git init
    echo "# $name" > README.md
    echo "node_modules/" > .gitignore

    # Open with dev
    dev
}
```

### Add Git Stash Browser

**Add to `zsh/fuzzy-helpers.zsh`:**

```bash
fgs() {
    local stash
    stash=$(git stash list | fzf --preview 'git stash show -p {1}' | awk '{print $1}' | tr -d ':')

    if [ -n "$stash" ]; then
        git stash apply "$stash"
    fi
}
```

### Add Docker Container Selector

**Add to `zsh/fuzzy-helpers.zsh`:**

```bash
fdc() {
    local container
    container=$(docker ps -a --format '{{.ID}} {{.Names}} {{.Status}}' | \
        fzf --preview 'docker logs {1}' | \
        awk '{print $1}')

    if [ -n "$container" ]; then
        docker exec -it "$container" /bin/bash
    fi
}
```

### Add Recent Files Opener

**Add to `zsh/fuzzy-helpers.zsh`:**

```bash
fr() {
    local file
    file=$(fd --type f --changed-within 7d | \
        fzf --preview 'bat --color=always {}')

    if [ -n "$file" ]; then
        nvim "$file"
    fi
}
```

---

## Module Organization

### Create Custom Module

Create your own module for personal commands:

**Create `zsh/custom.zsh`:**

```bash
# My Custom Commands

# Quick note taker
note() {
    local date=$(date +%Y-%m-%d)
    local file="$HOME/notes/$date.md"
    mkdir -p "$HOME/notes"
    nvim "$file"
}

# Your other custom commands...
```

**Source it in `.zshrc`:**

```bash
[ -f "$HOME/projects/cli-toolkit/zsh/custom.zsh" ] && \
    source "$HOME/projects/cli-toolkit/zsh/custom.zsh"
```

### Conditional Loading

Load modules only when tools are available:

**In your `.zshrc`:**

```bash
# Only load if docker is installed
if command -v docker &> /dev/null; then
    source "$HOME/projects/cli-toolkit/zsh/docker-helpers.zsh"
fi
```

---

## Performance Optimization

### Lazy Load zoxide

```bash
# Instead of: eval "$(zoxide init zsh)"
# Use lazy loading:
z() {
    unfunction z
    eval "$(zoxide init zsh)"
    z "$@"
}
```

### Reduce fzf Preview Depth

For large projects, limit preview depth:

```bash
--preview "eza --tree --level=1 --icons {}"  # Instead of level=2
```

---

## Theme Integration

### Match eza to Your Terminal Theme

**Edit `zsh/modern-tools.zsh`:**

```bash
# For dark themes
export EZA_COLORS="..."

# For light themes
alias ls='eza --icons --color=auto'
```

### bat Theme

```bash
# Set bat theme
export BAT_THEME="gruvbox-dark"

# Or per-command
alias cat='bat --theme=Dracula'
```

---

## Troubleshooting Customizations

### Test Individual Modules

```bash
# Test single module
source ~/projects/cli-toolkit/zsh/modern-tools.zsh
```

### Debug Function

Add debug output to functions:

```bash
dev() {
    echo "DEBUG: Starting dev in $(pwd)"
    # ... rest of function
}
```

### Check What's Loaded

```bash
# See all functions from CLI Toolkit
declare -f | grep -A 1 "^pf\|^dev\|^fcd"

# See all aliases
alias | grep -E "^(ls|ll|cat|find)="
```

---

## Backup Your Customizations

### Version Control

Add your customizations to git:

```bash
cd ~/projects/cli-toolkit
git add zsh/custom.zsh
git commit -m "Add custom commands"
```

### Export Settings

Create a settings file:

```bash
# Save current git config
git config --global --list | grep delta > delta-settings.txt

# Save environment variables
env | grep FZF > fzf-settings.txt
```

---

## Example Complete Customization

Here's a complete custom setup:

**`~/.zshrc` addition:**

```bash
# CLI Toolkit with customizations
export CLI_TOOLKIT_DIR="$HOME/projects/cli-toolkit"

# Custom project directories
export PROJECT_DIRS=(
    "$HOME/projects"
    "$HOME/work"
    "$HOME/personal"
)

# Source modules
source "$CLI_TOOLKIT_DIR/zsh/modern-tools.zsh"
source "$CLI_TOOLKIT_DIR/zsh/project-workflow.zsh"
source "$CLI_TOOLKIT_DIR/zsh/fuzzy-helpers.zsh"

# Customizations
alias ls='eza --icons --group-directories-first'
export BAT_THEME="Dracula"
export FZF_DEFAULT_OPTS="--height 80% --layout=reverse --border"

# Custom commands
work() { cd "$HOME/work" && pf; }
blog() { cd "$HOME/personal/blog" && dev; }
```

---

## Resources

- [fzf documentation](https://github.com/junegunn/fzf)
- [eza documentation](https://github.com/eza-community/eza)
- [bat themes](https://github.com/sharkdp/bat#highlighting-theme)
- [delta documentation](https://dandavison.github.io/delta/)
- [zoxide documentation](https://github.com/ajeetdsouza/zoxide)

---

## Contributing Your Customizations

If you create useful customizations, consider contributing them back:

1. Fork the project
2. Add your customization to a new module
3. Document it
4. Submit a pull request

See the main [README.md](../README.md) for contribution guidelines.
