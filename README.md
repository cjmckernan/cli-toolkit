# CLI Toolkit

> Modern CLI tools and workflow commands optimized for nvim + Claude Code + Ghostty terminal

A curated collection of modern command-line tools, shell functions, and workflow automation for developers who live in the terminal.

## Features

### 🎯 Interactive Project Selector
- Fuzzy find and launch projects with live preview
- Automatically opens nvim + Claude Code in split panes
- Navigate through your `~/projects` directory with ease

### ⚡ Modern CLI Tools
- **fzf** - Fuzzy finder for everything (files, history, branches)
- **eza** - Modern replacement for ls with icons and git integration
- **bat** - Better cat with syntax highlighting
- **fd** - Fast and user-friendly alternative to find
- **zoxide** - Smart directory jumper that learns your habits
- **lazygit** - Beautiful terminal UI for git
- **delta** - Syntax-highlighted git diffs with side-by-side view
- **btop** - Gorgeous system resource monitor

### 🚀 Workflow Automation
- One command to launch your dev environment (nvim + Claude in split)
- Automated Ghostty terminal split management via AppleScript
- Custom fuzzy finder commands for common tasks
- Git workflow shortcuts

## Installation

### Quick Install

```bash
git clone <your-repo-url> ~/projects/cli-toolkit
cd ~/projects/cli-toolkit
./install.sh
```

The installer will:
1. ✅ Check for Homebrew
2. ✅ Install modern CLI tools
3. ✅ Configure fzf shell integration
4. ✅ Configure git delta
5. ✅ Backup your existing `.zshrc`
6. ✅ Add CLI Toolkit to your shell configuration

### Manual Installation

If you prefer manual installation:

```bash
# Install tools
brew install fzf zoxide eza bat fd lazygit git-delta btop

# Configure fzf
$(brew --prefix)/opt/fzf/install --key-bindings --completion

# Add to ~/.zshrc
source ~/projects/cli-toolkit/zsh/modern-tools.zsh
source ~/projects/cli-toolkit/zsh/project-workflow.zsh
source ~/projects/cli-toolkit/zsh/fuzzy-helpers.zsh

# Configure git delta
git config --global core.pager "delta"
git config --global interactive.diffFilter "delta --color-only"
git config --global delta.side-by-side true
git config --global delta.line-numbers true
```

## Quick Start

After installation, reload your shell:

```bash
source ~/.zshrc
```

Try these commands:

```bash
pf          # Interactive project selector (THE MAIN ONE!)
ll          # Beautiful file listing with git status
lg          # Open lazygit
Ctrl+R      # Fuzzy search command history
fv          # Fuzzy find and open file in nvim
```

## Commands Reference

### Project Workflow

| Command | Description |
|---------|-------------|
| `pf` | 🎯 Interactive project selector (fuzzy find + open with dev) |
| `pcd` | Interactive project navigator (just cd, no dev) |
| `dev [dir]` | Open nvim + claude in horizontal split (top/bottom) |
| `devh [dir]` | Open nvim + claude in vertical split (left/right) |
| `p <name>` | Open project from ~/projects/<name> |
| `proj [dir]` | Simple nvim opener (no auto-split) |
| `c` | Launch claude in current directory |
| `sc` | Split vertically and open claude |

### Modern Tool Aliases

| Alias | Command | Description |
|-------|---------|-------------|
| `ls` | `eza --icons` | List files with icons |
| `ll` | `eza -la --icons --git` | Detailed list with git status |
| `lt` | `eza --tree --icons --level=2` | Tree view (2 levels) |
| `cat` | `bat --style=plain` | View files with syntax highlighting |
| `find` | `fd` | Fast file finder |
| `lg` | `lazygit` | Git TUI |
| `top` | `btop` | System monitor |

### Fuzzy Finder Commands

| Command | Description |
|---------|-------------|
| `fcd` | Fuzzy cd into any directory |
| `fv` | Fuzzy find and open file in nvim |
| `fgb` | Fuzzy git branch checkout |
| `fkill` | Fuzzy process killer |
| `Ctrl+R` | Fuzzy search command history |
| `Ctrl+T` | Fuzzy file finder |

### Git Shortcuts

| Alias | Command | Description |
|-------|---------|-------------|
| `gd` | `git diff` | Show diff with delta |
| `gds` | `git diff --staged` | Show staged diff |
| `gl` | `git log --oneline --graph` | Graph log view |

## Project Structure

```
cli-toolkit/
├── README.md                    # This file
├── install.sh                   # Automated installer
├── zsh/
│   ├── modern-tools.zsh        # Tool aliases and configs
│   ├── project-workflow.zsh    # Project workflow commands
│   └── fuzzy-helpers.zsh       # Fuzzy finder helpers
├── docs/
│   ├── USAGE.md                # Detailed usage guide
│   ├── COMMANDS.md             # Complete command reference
│   └── CUSTOMIZATION.md        # Customization guide
└── scripts/
    └── uninstall.sh            # Uninstaller (optional)
```

## Typical Workflow

### Starting a coding session

```bash
# Option 1: Interactive selector (RECOMMENDED)
pf                              # Choose from visual list

# Option 2: Quick launch by name
p my-project                    # If you know the name

# Option 3: Smart jump
z my-proj && dev                # zoxide learns your habits
```

### Working with files

```bash
ll                              # See what's here
fv                              # Fuzzy find and edit a file
fcd                             # Navigate to any directory
```

### Git workflow

```bash
lg                              # Use lazygit TUI
# or traditional commands with enhancements
gd                              # Beautiful diff with delta
gds                             # Preview staged changes
gl                              # Graph log
```

## Customization

### Change Default Projects Directory

Edit `zsh/project-workflow.zsh` and change the `$HOME/projects` path:

```bash
# Change this line in pf() and pcd() functions
project=$(fd --type d --max-depth 1 . "$HOME/projects" --exec basename | \
```

### Adjust Split Orientation

By default, `dev` uses horizontal split (top/bottom). To change the default:
- Edit `.zshrc` usage comments
- Swap the `dev` and `devh` function implementations in `zsh/project-workflow.zsh`

### Customize fzf Behavior

Edit the `FZF_DEFAULT_OPTS` in `zsh/modern-tools.zsh`:

```bash
export FZF_DEFAULT_OPTS="--height 40% --layout=reverse --border ..."
```

## Requirements

- **macOS** (for AppleScript automation)
- **Ghostty terminal** (for split management)
- **Homebrew** (for installing tools)
- **Neovim** (for editing)
- **Claude Code CLI** (for AI assistance)
- **Zsh** (default shell on macOS)

## Troubleshooting

### Commands not found after install

```bash
source ~/.zshrc
```

### fzf preview not working

Make sure `bat` is installed:
```bash
which bat
```

### Ghostty splits not working

- Verify you're using Ghostty terminal (not iTerm/Terminal.app)
- The AppleScript commands require Ghostty to be the active application

### zoxide not jumping to directories

zoxide needs to learn your patterns first. Use `cd` normally for a while, then start using `z`:

```bash
z -l                # List all tracked directories
```

## Uninstallation

To remove CLI Toolkit:

1. Remove the source lines from `~/.zshrc`:
   ```bash
   # Remove the "CLI Toolkit" section
   ```

2. Optionally uninstall tools:
   ```bash
   brew uninstall fzf zoxide eza bat fd lazygit git-delta btop
   ```

3. Restore git config:
   ```bash
   git config --global --unset core.pager
   git config --global --unset interactive.diffFilter
   ```

4. Reload shell:
   ```bash
   source ~/.zshrc
   ```

## Contributing

Contributions welcome! Feel free to:
- Add new workflow commands
- Improve existing functions
- Add documentation
- Report issues
- Suggest new tools

## License

MIT License - See LICENSE file for details

## Credits

- Inspired by [ThePrimeagen's tmux-sessionizer](https://github.com/ThePrimeagen/.dotfiles)
- Built with [fzf](https://github.com/junegunn/fzf)
- Powered by modern CLI tools from the open-source community

## Author

Created for developers who want a fast, beautiful, and productive terminal workflow with nvim + Claude Code + Ghostty.

---

**Happy coding! 🚀**

For detailed documentation, see the [docs/](docs/) directory.
