# ============================================================================
# Project Workflow Commands
# Optimized for nvim + Claude Code + Ghostty terminal
# ============================================================================
#
# Usage:
#   pf          - 🎯 Interactive project selector (fuzzy find + open with dev)
#   pcd         - Interactive project navigator (just cd, no dev)
#   dev [dir]   - Open nvim + claude in horizontal split (top/bottom)
#   devh [dir]  - Open nvim + claude in vertical split (side by side)
#   p <name>    - Open project from ~/projects/<name> with nvim + claude
#   proj [dir]  - Simple nvim opener (no auto split)
#   c           - Launch claude in current directory
#   sc          - Split vertically and open claude

# Automated dev session - opens nvim, splits horizontally, runs claude
dev() {
    local dir="${1:-.}"
    cd "$dir" || return

    # Use AppleScript to automate the whole workflow
    osascript <<EOF
tell application "System Events"
    tell process "Ghostty"
        -- Type nvim command in current pane
        keystroke "nvim ."
        keystroke return

        -- Wait for nvim to load
        delay 0.5

        -- Create horizontal split (Cmd+D)
        keystroke "d" using {command down}

        -- Wait for split to be created
        delay 0.3

        -- Type claude in new pane
        keystroke "claude"
        keystroke return
    end tell
end tell
EOF
}

# Vertical split dev session - nvim on left, claude on right
devh() {
    local dir="${1:-.}"
    cd "$dir" || return

    osascript <<EOF
tell application "System Events"
    tell process "Ghostty"
        keystroke "nvim ."
        keystroke return
        delay 0.5
        keystroke "d" using {command down, shift down}  -- Vertical split
        delay 0.3
        keystroke "claude"
        keystroke return
    end tell
end tell
EOF
}

# Interactive project selector with fzf - THE MAIN ONE
pf() {
    local project
    project=$(fd --type d --max-depth 1 . "$HOME/projects" --exec basename | \
        fzf --height 60% \
            --layout=reverse \
            --border \
            --prompt="Select Project: " \
            --preview "eza --tree --level=2 --icons --git $HOME/projects/{}" \
            --preview-window=right:60%)

    if [ -n "$project" ]; then
        cd "$HOME/projects/$project"
        dev
    fi
}

# Interactive project navigator (just cd, no dev)
pcd() {
    local project
    project=$(fd --type d --max-depth 1 . "$HOME/projects" --exec basename | \
        fzf --height 60% \
            --layout=reverse \
            --border \
            --prompt="Navigate to Project: " \
            --preview "eza --tree --level=2 --icons --git $HOME/projects/{}" \
            --preview-window=right:60%)

    if [ -n "$project" ]; then
        cd "$HOME/projects/$project"
    fi
}

# Quick project opener by name - opens project, nvim + claude
p() {
    local project_dir="$HOME/projects/$1"
    if [ -d "$project_dir" ]; then
        cd "$project_dir"
        dev
    else
        echo "Project not found: $project_dir"
    fi
}

# Simple project opener - just nvim, no split
proj() {
    local dir="${1:-.}"
    cd "$dir" || return
    nvim .
}

# Open claude in current directory
c() {
    claude
}

# Just split and open claude (no nvim)
sc() {
    osascript <<EOF
tell application "System Events"
    tell process "Ghostty"
        keystroke "d" using {command down, shift down}  -- Vertical split
        delay 0.3
        keystroke "claude"
        keystroke return
    end tell
end tell
EOF
}
