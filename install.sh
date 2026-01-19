#!/bin/bash

# ============================================================================
# CLI Toolkit Installer
# Install modern CLI tools and workflow commands for nvim + Claude + Ghostty
# ============================================================================

set -e  # Exit on error

TOOLKIT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.cli-toolkit-backups/$(date +%Y%m%d_%H%M%S)"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

print_status() {
    echo -e "${BLUE}==>${NC} $1"
}

print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}!${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

# Check if running on macOS
if [[ "$OSTYPE" != "darwin"* ]]; then
    print_error "This installer is designed for macOS only"
    exit 1
fi

print_status "Starting CLI Toolkit installation..."

# Check for Homebrew
if ! command -v brew &> /dev/null; then
    print_error "Homebrew is not installed"
    echo "Please install Homebrew first: https://brew.sh"
    exit 1
fi
print_success "Homebrew found"

# Create backup directory
mkdir -p "$BACKUP_DIR"
print_status "Backup directory created: $BACKUP_DIR"

# Backup existing .zshrc if it exists
if [ -f "$HOME/.zshrc" ]; then
    cp "$HOME/.zshrc" "$BACKUP_DIR/.zshrc.backup"
    print_success "Backed up .zshrc to $BACKUP_DIR"
fi

# Install modern CLI tools
print_status "Installing modern CLI tools..."
TOOLS=(fzf zoxide eza bat fd lazygit git-delta btop)

for tool in "${TOOLS[@]}"; do
    if brew list --formula | grep -q "^${tool}\$"; then
        print_warning "$tool already installed (skipping)"
    else
        print_status "Installing $tool..."
        brew install "$tool"
        print_success "$tool installed"
    fi
done

# Install fzf shell integration
print_status "Configuring fzf shell integration..."
if [ -f "$HOME/.fzf.zsh" ]; then
    print_warning "fzf already configured (skipping)"
else
    "$(brew --prefix)"/opt/fzf/install --key-bindings --completion --no-update-rc
    print_success "fzf shell integration configured"
fi

# Configure git to use delta
print_status "Configuring git delta..."
git config --global core.pager "delta"
git config --global interactive.diffFilter "delta --color-only"
git config --global delta.navigate true
git config --global delta.light false
git config --global delta.side-by-side true
git config --global delta.line-numbers true
git config --global merge.conflictstyle "diff3"
git config --global diff.colorMoved "default"
print_success "Git delta configured"

# Add source lines to .zshrc if not already present
print_status "Updating .zshrc..."

ZSHRC_ADDITIONS="
# ============================================================================
# CLI Toolkit - Modern CLI tools and workflow commands
# Installed from: $TOOLKIT_DIR
# ============================================================================

# Source CLI Toolkit modules
[ -f \"$TOOLKIT_DIR/zsh/modern-tools.zsh\" ] && source \"$TOOLKIT_DIR/zsh/modern-tools.zsh\"
[ -f \"$TOOLKIT_DIR/zsh/project-workflow.zsh\" ] && source \"$TOOLKIT_DIR/zsh/project-workflow.zsh\"
[ -f \"$TOOLKIT_DIR/zsh/fuzzy-helpers.zsh\" ] && source \"$TOOLKIT_DIR/zsh/fuzzy-helpers.zsh\"
"

# Check if already added
if grep -q "CLI Toolkit" "$HOME/.zshrc" 2>/dev/null; then
    print_warning "CLI Toolkit already configured in .zshrc (skipping)"
else
    echo "$ZSHRC_ADDITIONS" >> "$HOME/.zshrc"
    print_success "Added CLI Toolkit to .zshrc"
fi

# Create projects directory if it doesn't exist
if [ ! -d "$HOME/projects" ]; then
    mkdir -p "$HOME/projects"
    print_success "Created ~/projects directory"
else
    print_warning "~/projects directory already exists"
fi

echo ""
print_success "Installation complete!"
echo ""
echo "Next steps:"
echo "  1. Reload your shell: ${BLUE}source ~/.zshrc${NC}"
echo "  2. Try the interactive project selector: ${BLUE}pf${NC}"
echo "  3. View the documentation: ${BLUE}cat $TOOLKIT_DIR/README.md${NC}"
echo ""
echo "Key commands:"
echo "  ${GREEN}pf${NC}       - Interactive project selector"
echo "  ${GREEN}dev${NC}      - Open nvim + claude (horizontal split)"
echo "  ${GREEN}fv${NC}       - Fuzzy find and open file in nvim"
echo "  ${GREEN}lg${NC}       - Launch lazygit"
echo "  ${GREEN}Ctrl+R${NC}   - Fuzzy search command history"
echo ""
echo "Backups saved to: $BACKUP_DIR"
