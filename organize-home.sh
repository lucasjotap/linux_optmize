#!/bin/bash
# Script to organize home directory structure
# Run with: bash organize-home.sh

set -e

HOME_DIR="$HOME"

echo "=== Organizing Home Directory ==="
echo ""

# Create standard directories if they don't exist
echo "Creating standard directories..."
mkdir -p "$HOME_DIR/Documents/Projects"
mkdir -p "$HOME_DIR/Documents/Work"
mkdir -p "$HOME_DIR/Documents/Personal"
mkdir -p "$HOME_DIR/Documents/Archive"
mkdir -p "$HOME_DIR/Downloads/Archive"
mkdir -p "$HOME_DIR/.local/bin"
mkdir -p "$HOME_DIR/.local/share"
mkdir -p "$HOME_DIR/.config"

# Organize scripts
if [ -d "$HOME_DIR/scripts" ] || [ -f "$HOME_DIR/*.sh" ] 2>/dev/null; then
    echo "Organizing scripts..."
    mkdir -p "$HOME_DIR/.local/bin"
    find "$HOME_DIR" -maxdepth 1 -name "*.sh" -type f -executable -not -path "$HOME_DIR/Projects/clean_linux/*" -exec mv {} "$HOME_DIR/.local/bin/" \; 2>/dev/null || true
fi

# Create a bin directory for user scripts
if [ ! -d "$HOME_DIR/bin" ]; then
    echo "Creating ~/bin directory..."
    mkdir -p "$HOME_DIR/bin"
fi

# Organize configuration files
echo "Organizing configuration files..."
if [ -d "$HOME_DIR/.config" ]; then
    # Move dotfiles to .config if they're in home root (optional, be careful)
    echo "Configuration directory ready: ~/.config"
fi

# Create a backup directory for important files
echo "Creating backup directory..."
mkdir -p "$HOME_DIR/Backups"

# Create a notes directory
echo "Creating notes directory..."
mkdir -p "$HOME_DIR/Documents/Notes"

# Create a temporary workspace
echo "Creating temporary workspace..."
mkdir -p "$HOME_DIR/Workspace/temp"

echo ""
echo "=== Directory Organization Complete ==="
echo ""
echo "Created/Verified directories:"
echo "  ~/Documents/Projects"
echo "  ~/Documents/Work"
echo "  ~/Documents/Personal"
echo "  ~/Documents/Archive"
echo "  ~/Documents/Notes"
echo "  ~/Downloads/Archive"
echo "  ~/.local/bin"
echo "  ~/bin"
echo "  ~/Backups"
echo "  ~/Workspace/temp"
echo ""
echo "Tip: Move your scripts to ~/.local/bin or ~/bin for better organization"

