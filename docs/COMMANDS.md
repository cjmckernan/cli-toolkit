# Command Reference

Complete reference of all commands, aliases, and shortcuts provided by CLI Toolkit.

## Project Workflow Commands

### pf
**Interactive project selector**

Fuzzy find and open projects from `~/projects/` with nvim + Claude.

```bash
pf
```

- **What it does**: Shows interactive list of projects with live preview
- **Preview**: Shows project tree structure with git status
- **Navigation**: Arrow keys or type to filter
- **Action**: Opens selected project with `dev` command
- **Cancel**: Press Esc

---

### pcd
**Project change directory**

Navigate to a project without opening dev environment.

```bash
pcd
```

- **What it does**: Shows same interface as `pf` but only cd's
- **Use case**: When you want to explore or run commands before editing

---

### dev
**Development environment launcher (horizontal)**

Opens nvim in top pane, Claude in bottom pane.

```bash
dev [directory]
```

- **Arguments**: Optional directory path (defaults to current)
- **Split**: Horizontal (top/bottom)
- **Timing**: 0.5s delay for nvim load, 0.3s for split creation
- **Requires**: Ghostty terminal, AppleScript permissions

---

### devh
**Development environment launcher (vertical)**

Opens nvim in left pane, Claude in right pane.

```bash
devh [directory]
```

- **Arguments**: Optional directory path (defaults to current)
- **Split**: Vertical (left/right)
- **Use case**: Wide screens, side-by-side preference

---

### p
**Quick project launcher**

Open project by name from `~/projects/`.

```bash
p <project-name>
```

- **Arguments**: Project name (required)
- **Example**: `p DataXIngestionLambda`
- **Error**: Prints message if project not found
- **Action**: cd's to project and runs `dev`

---

### proj
**Simple nvim opener**

Opens nvim without splits or Claude.

```bash
proj [directory]
```

- **Arguments**: Optional directory path (defaults to current)
- **Use case**: Quick edits, no AI assistance needed

---

### c
**Launch Claude**

Starts Claude Code CLI in current directory.

```bash
c
```

- **What it does**: Runs `claude` command
- **Use case**: Adding Claude to existing session

---

### sc
**Split and Claude**

Creates Ghostty split and launches Claude.

```bash
sc
```

- **Split**: Vertical (right pane)
- **Use case**: Already working, want to add Claude

---

## Modern Tool Aliases

### ls → eza
**List files with icons**

```bash
ls [options]
```

- **Original**: `eza --icons`
- **Features**: Colors, icons, git-aware
- **Examples**:
  - `ls -l` - Long format with icons
  - `ls -a` - Show hidden files

---

### ll → eza
**Detailed list with git status**

```bash
ll
```

- **Original**: `eza -la --icons --git`
- **Shows**: Permissions, size, date, git status
- **Git indicators**:
  - `[M]` - Modified
  - `[A]` - Added
  - `[D]` - Deleted
  - `[??]` - Untracked

---

### lt → eza
**Tree view (2 levels)**

```bash
lt
```

- **Original**: `eza --tree --icons --level=2`
- **Depth**: 2 levels deep
- **Use case**: Quick project overview

---

### tree → eza
**Full tree view**

```bash
tree [directory]
```

- **Original**: `eza --tree --icons`
- **Depth**: All levels
- **Features**: Icons, colors, git status

---

### cat → bat
**View file with syntax highlighting**

```bash
cat <file>
```

- **Original**: `bat --style=plain --paging=never`
- **Features**: Syntax highlighting, line numbers
- **Example**: `cat src/main.js`

---

### catp → bat
**View file with pager**

```bash
catp <file>
```

- **Original**: `bat`
- **Use case**: Long files that need scrolling
- **Navigation**: Space/arrows to scroll, q to quit

---

### find → fd
**Fast file finder**

```bash
find [pattern]
```

- **Original**: `fd`
- **Features**: Faster, simpler syntax, respects .gitignore
- **Examples**:
  - `find '*.js'` - Find JavaScript files
  - `find -e py` - Find by extension
  - `find -t d api` - Find directories named 'api'

---

### lg → lazygit
**Git TUI**

```bash
lg
```

- **Original**: `lazygit`
- **Interface**: Full-screen terminal UI
- **Features**: Stage, commit, push, pull, branch management

---

### top → btop
**System resource monitor**

```bash
top
```

- **Original**: `btop`
- **Features**: CPU, RAM, disk, network, processes
- **Interface**: Beautiful graphs and colors

---

### help → tldr
**Quick command help**

```bash
help <command>
```

- **Original**: `tldr`
- **Features**: Simplified man pages with examples
- **Example**: `help tar`

---

## Git Aliases

### gd
**Git diff with delta**

```bash
gd [options]
```

- **Original**: `git diff`
- **Features**: Syntax highlighting, side-by-side view
- **Example**: `gd HEAD~1`

---

### gds
**Git diff staged**

```bash
gds
```

- **Original**: `git diff --staged`
- **Use case**: Preview what will be committed

---

### gl
**Git log graph**

```bash
gl [options]
```

- **Original**: `git log --oneline --graph --decorate`
- **Features**: Visual branch graph, one-line commits
- **Example**: `gl -10` (last 10 commits)

---

## Fuzzy Helper Commands

### fcd
**Fuzzy change directory**

Navigate to any subdirectory with fuzzy search.

```bash
fcd
```

- **Search**: All subdirectories recursively
- **Preview**: Tree view of directory
- **Excludes**: .git directories

---

### fv
**Fuzzy open in vim**

Find and open file in nvim with preview.

```bash
fv
```

- **Search**: All files recursively
- **Preview**: File contents with syntax highlighting
- **Respects**: .gitignore
- **Action**: Opens selected file in nvim

---

### fgb
**Fuzzy git branch**

Checkout git branch with fuzzy search.

```bash
fgb
```

- **Shows**: Local and remote branches
- **Preview**: Recent commits on branch
- **Action**: Checks out selected branch

---

### fkill
**Fuzzy process killer**

Kill processes with fuzzy search.

```bash
fkill
```

- **Shows**: All running processes
- **Search**: By name or PID
- **Multi-select**: Tab to select multiple
- **Action**: Kills selected process(es)
- **Signal**: SIGKILL (force kill)

---

## Keyboard Shortcuts

### fzf Built-in

| Shortcut | Command | Description |
|----------|---------|-------------|
| `Ctrl+R` | History search | Fuzzy search command history |
| `Ctrl+T` | File finder | Insert file path at cursor |
| `Alt+C` | Directory jump | cd to selected directory |

### Ghostty Terminal

| Shortcut | Action | Description |
|----------|--------|-------------|
| `Cmd+D` | Horizontal split | Split pane top/bottom |
| `Cmd+Shift+D` | Vertical split | Split pane left/right |
| `Cmd+W` | Close pane | Close current split |
| `Ctrl+D` | Exit shell | Exit shell (closes pane) |

### Optional Ghostty Navigation

Add to `~/.config/ghostty/config`:

```
keybind = cmd+h=goto_split:left
keybind = cmd+j=goto_split:bottom
keybind = cmd+k=goto_split:top
keybind = cmd+l=goto_split:right
```

---

## Tool-Specific Commands

### bat

```bash
bat [options] <file>
```

**Common options:**
- `-n` - Line numbers only (no grid)
- `-A` - Show all characters (spaces, tabs)
- `-l <lang>` - Force language for syntax highlighting
- `--style=plain` - No decorations

---

### fd

```bash
fd [pattern] [path]
```

**Common options:**
- `-t f` - Files only
- `-t d` - Directories only
- `-e <ext>` - Filter by extension
- `-H` - Include hidden files
- `-E <pattern>` - Exclude pattern
- `-x <cmd>` - Execute command on results

**Examples:**
```bash
fd '*.js'                    # Find JavaScript files
fd -t d api                  # Find directories named 'api'
fd -e py -x cat              # Find Python files and cat them
fd pattern -E node_modules   # Exclude node_modules
```

---

### eza

```bash
eza [options] [path]
```

**Common options:**
- `-l` - Long format
- `-a` - Show hidden files
- `-T` - Tree view
- `--icons` - Show icons
- `--git` - Show git status
- `--level=<n>` - Tree depth

**Examples:**
```bash
eza -la --git                # Detailed list with git status
eza --tree --level=3         # Tree view, 3 levels deep
eza -l --sort=modified       # Sort by modification time
```

---

### zoxide

```bash
z <pattern>
```

**Common commands:**
- `z <pattern>` - Jump to directory
- `zi` - Interactive selection
- `z -l` - List all directories
- `z <pattern> <pattern>` - Multiple patterns

**Examples:**
```bash
z proj                       # Jump to projects
z api test                   # Jump to api/test
zi                           # Interactive mode
z -l | grep src             # List directories with 'src'
```

---

## Environment Variables

### FZF Configuration

```bash
FZF_DEFAULT_COMMAND          # Command to generate file list
FZF_CTRL_T_COMMAND          # Command for Ctrl+T
FZF_DEFAULT_OPTS            # Default fzf options
```

**Set in**: `zsh/modern-tools.zsh`

---

## Function Signatures

For developers who want to understand or modify the functions:

```bash
# Project workflow
pf()                         # No arguments
pcd()                        # No arguments
dev([directory])             # Optional directory path
devh([directory])            # Optional directory path
p(project_name)              # Required project name
proj([directory])            # Optional directory path
c()                          # No arguments
sc()                         # No arguments

# Fuzzy helpers
fcd()                        # No arguments
fv()                         # No arguments
fgb()                        # No arguments
fkill()                      # No arguments
```

---

## Exit Codes

All functions follow standard exit code conventions:
- `0` - Success
- `1` - General error
- `127` - Command not found

Functions use `|| return` to safely exit on errors.

---

## Dependencies

### Required
- Ghostty terminal
- Neovim
- Claude Code CLI
- Zsh

### Tools (installed by CLI Toolkit)
- fzf
- eza
- bat
- fd
- zoxide
- lazygit
- git-delta
- btop

---

## See Also

- [USAGE.md](USAGE.md) - Detailed usage guide with examples
- [CUSTOMIZATION.md](CUSTOMIZATION.md) - How to customize commands
- [README.md](../README.md) - Project overview and installation
