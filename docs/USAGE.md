# Usage Guide

Complete guide to using CLI Toolkit commands and workflows.

## Table of Contents

- [Interactive Project Selector](#interactive-project-selector)
- [Development Workflow](#development-workflow)
- [File Navigation](#file-navigation)
- [Git Workflow](#git-workflow)
- [System Monitoring](#system-monitoring)
- [Keyboard Shortcuts](#keyboard-shortcuts)
- [Pro Tips](#pro-tips)

## Interactive Project Selector

### pf - Project Fuzzy Selector

The main command you'll use. Opens an interactive fuzzy finder for all projects in `~/projects/`.

```bash
pf
```

**Features:**
- Live preview shows project structure (2 levels deep)
- Git status visible in preview
- Arrow keys or fuzzy search to navigate
- Enter to open project with nvim + Claude in split
- Esc to cancel

**Example workflow:**
```bash
$ pf
# Type "data" to filter
# Arrow down to "DataXIngestionLambda"
# Press Enter
# → nvim opens with Claude in split pane
```

### pcd - Project Change Directory

Same as `pf` but only navigates to the project without launching dev environment.

```bash
pcd
```

**Use cases:**
- You want to explore the project first
- You need to run other commands before opening editor
- You want to check git status or run tests first

**Example:**
```bash
$ pcd
# Select "my-api-project"
# Now you're in ~/projects/my-api-project
$ ll                  # Check what's here
$ lg                  # Open lazygit
```

## Development Workflow

### dev - Horizontal Split Dev Session

Opens nvim in top pane, Claude in bottom pane.

```bash
dev [directory]
```

**Examples:**
```bash
dev                           # Open in current directory
dev ~/projects/my-app        # Open specific directory
cd ~/projects/my-app && dev  # Navigate then open
```

**What happens:**
1. Opens nvim with current directory
2. Waits 0.5s for nvim to load
3. Creates horizontal split (Cmd+D)
4. Launches Claude in bottom pane

### devh - Vertical Split Dev Session

Opens nvim in left pane, Claude in right pane.

```bash
devh [directory]
```

**Use when:**
- You have a wide screen
- You prefer side-by-side layout
- You want to reference Claude output while coding

### p - Project Quick Launcher

Open a project by name without interactive selector.

```bash
p <project-name>
```

**Examples:**
```bash
p DataXIngestionLambda
p my-app
p cli-toolkit
```

**When to use:**
- You know exact project name
- You want to script project opening
- Faster than interactive selector for known projects

### proj - Simple nvim Opener

Just opens nvim without any split or Claude.

```bash
proj [directory]
```

**Use cases:**
- Quick file edits
- You don't need Claude
- Working in non-project directories

### c - Launch Claude

Launch Claude in current directory without nvim.

```bash
c
```

**Example workflow:**
```bash
cd ~/projects/my-app
nvim src/main.js     # Edit in nvim
# Exit nvim
c                     # Ask Claude about the code
```

### sc - Split and Claude

Creates a new split and opens Claude.

```bash
sc
```

**Use case:**
You're already in nvim and want to open Claude in a split:
```bash
# In terminal with nvim running
sc                    # Creates split, launches Claude
```

## File Navigation

### Modern ls Commands

```bash
ls                    # Colorful list with icons
ll                    # Detailed list with git status, permissions
lt                    # Tree view (2 levels deep)
tree                  # Full tree view (alias for eza --tree)
```

**Examples:**
```bash
$ ll
drwxr-xr-x  10 user staff  320  Jan 19 12:00 src
-rw-r--r--   1 user staff 1.2K Jan 19 11:30 README.md [M]
-rw-r--r--   1 user staff  456  Jan 19 10:15 package.json
```
The `[M]` indicates git modified status!

### Fuzzy File Commands

#### fcd - Fuzzy Change Directory

Navigate to any subdirectory with fuzzy search.

```bash
fcd
```

**Features:**
- Searches all subdirectories
- Shows tree preview
- Fuzzy matching

**Example:**
```bash
$ fcd
# Type "comp"
# Matches: src/components/, lib/compute/, tests/comparison/
# Select and press Enter
```

#### fv - Fuzzy Open in Vim

Find and open any file in nvim with preview.

```bash
fv
```

**Features:**
- Full-text preview with syntax highlighting
- Searches recursively
- Respects .gitignore

**Example:**
```bash
$ fv
# Type "auth"
# See: src/auth.js, lib/authentication.py, tests/auth_test.js
# Preview shows file contents
# Press Enter to open in nvim
```

### Smart Navigation with zoxide

After using `cd` normally for a while, zoxide learns your patterns:

```bash
z proj               # Goes to ~/projects/something
z data               # Goes to ~/projects/DataXIngestionLambda
z api test           # Goes to ~/projects/my-api/tests
zi                   # Interactive mode
z -l                 # List all tracked directories
```

**How it works:**
- Tracks directories you `cd` into
- Ranks by "frecency" (frequency + recency)
- Matches partial names
- Gets smarter over time

## Git Workflow

### lazygit - Git TUI

Beautiful terminal UI for git operations.

```bash
lg
```

**Key bindings:**
- `space` - Stage/unstage files or hunks
- `c` - Commit
- `P` - Push
- `p` - Pull
- `a` - Stage all
- `d` - View diff
- `?` - Help menu
- `q` - Quit

**Workflow example:**
```bash
$ lg
# Navigate to modified files
# Press 'space' to stage
# Press 'c' to commit
# Type commit message
# Press 'P' to push
```

### Git Aliases with Delta

All git diff commands now use delta with beautiful formatting.

```bash
gd                    # git diff with syntax highlighting
gds                   # git diff --staged
gl                    # git log --oneline --graph
```

**Delta features:**
- Side-by-side diff view
- Syntax highlighting
- Line numbers
- Git status colors
- Navigation support

### Fuzzy Git Branch

```bash
fgb
```

**Features:**
- Shows all local and remote branches
- Preview shows branch commit history
- Fuzzy search branch names
- Automatically checks out selected branch

**Example:**
```bash
$ fgb
# Type "feat"
# See: feature/auth, feature/api, feature/ui
# Preview shows recent commits
# Press Enter to checkout
```

## System Monitoring

### btop - System Monitor

Beautiful system resource monitor.

```bash
btop
```

**Features:**
- CPU, memory, disk, network usage
- Process list with filtering
- Mouse support
- Customizable layout

**Controls:**
- `q` - Quit
- `m` - Change menu
- `+/-` - Scale graph
- Click process to select
- `k` - Kill process

### fkill - Fuzzy Process Killer

Interactive process selector for killing processes.

```bash
fkill
```

**Usage:**
1. Shows all running processes
2. Fuzzy search by name or PID
3. Arrow keys to select
4. Press Enter to kill
5. Tab to select multiple

**Example:**
```bash
$ fkill
# Type "node"
# See all node processes
# Select the one to kill
# Press Enter
```

## Keyboard Shortcuts

### fzf Built-in Shortcuts

These work in any terminal after installation:

| Shortcut | Action |
|----------|--------|
| `Ctrl+R` | Fuzzy search command history |
| `Ctrl+T` | Fuzzy find file (inserts path) |
| `Alt+C` | Fuzzy cd into directory |

### Ghostty Terminal Splits

| Shortcut | Action |
|----------|--------|
| `Cmd+D` | Horizontal split |
| `Cmd+Shift+D` | Vertical split |
| `Cmd+W` | Close split |
| `Ctrl+D` | Exit shell (closes split) |

**Optional navigation** (add to `~/.config/ghostty/config`):
```
keybind = cmd+h=goto_split:left
keybind = cmd+j=goto_split:bottom
keybind = cmd+k=goto_split:top
keybind = cmd+l=goto_split:right
```

## Pro Tips

### 1. Combine Commands

```bash
z proj && fv          # Jump to project, find and edit file
pcd && ll && lg       # Select project, list files, open git UI
cd ~/projects && fcd  # Go to projects, fuzzy select subdirectory
```

### 2. Use Previews

All fuzzy finders have previews - take your time to browse before selecting.

### 3. Let zoxide Learn

Use normal `cd` for a few days before switching to `z`. It gets smarter over time.

### 4. Ctrl+R is Your Friend

Press `Ctrl+R` whenever you can't remember a command. Much faster than `history | grep`.

### 5. lazygit Staging

In lazygit, you can stage individual hunks (parts of files) by pressing `space` on them.

### 6. bat for Logs

```bash
cat error.log        # Now uses bat with syntax highlighting
catp error.log       # Same but with pager for long files
```

### 7. Quick Project Context

```bash
$ pcd               # Select project
$ lt                # See tree structure
$ ll                # See git status of files
$ lg                # Open git UI
```

### 8. fd for Complex Searches

```bash
fd -e js            # Find all .js files
fd -t d api         # Find directories named 'api'
fd pattern -x cat   # Find and cat matching files
```

### 9. Shell History Search

Press `Ctrl+R` and type any part of a previous command - even from the middle!

### 10. Multiple fkill

In `fkill`, press `Tab` to select multiple processes, then kill them all at once.

## Common Workflows

### Morning Startup

```bash
pf                  # Select today's project
# nvim + Claude open automatically
```

### Switching Projects

```bash
# In nvim, exit with :q
pf                  # Select next project
```

### Code Review

```bash
pcd                 # Select project to review
ll                  # See what changed
gd                  # Review diffs
lg                  # Use git UI to navigate commits
```

### Quick Fix

```bash
z proj              # Jump to project
fv                  # Find file to fix
# Make changes in nvim
# Exit
lg                  # Stage, commit, push
```

### Exploring New Codebase

```bash
pcd                 # Navigate to project
lt                  # See structure
fcd                 # Navigate deeper
ll                  # See files
bat README.md       # Read docs
```

### File Search and Edit

```bash
cd ~/projects/my-app
fv                  # Fuzzy find file
# Or search content first
rg "TODO"           # Find TODOs
fv                  # Open file to fix them
```

## Next Steps

- See [COMMANDS.md](COMMANDS.md) for complete command reference
- See [CUSTOMIZATION.md](CUSTOMIZATION.md) for customization options
- Read tool-specific docs: `tldr <command>`
