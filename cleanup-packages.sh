#!/bin/bash
# Script to clean up unused packages and optimize system
# Run with: sudo bash cleanup-packages.sh

set -e

echo "=== Cleaning Up Packages and System ==="
echo ""

# Update package lists
echo "Updating package lists..."
apt-get update

# Remove orphaned packages
echo "Removing orphaned packages..."
apt-get autoremove -y

# Remove packages that are no longer needed
echo "Removing packages that are no longer needed..."
apt-get autoclean -y

# Clean apt cache
echo "Cleaning apt cache..."
apt-get clean

# Remove old kernels (keep current and one previous)
echo "Removing old kernels..."
apt-get autoremove --purge -y

# Clean up snap packages
echo "Cleaning up old snap revisions..."
snap list --all | awk '/disabled/{print $1, $3}' | while read snapname revision; do
    snap remove "$snapname" --revision="$revision" 2>/dev/null || true
done

# Clean up pip cache
if command -v pip3 &> /dev/null; then
    echo "Cleaning pip cache..."
    pip3 cache purge 2>/dev/null || true
fi

# Clean up npm cache
if command -v npm &> /dev/null; then
    echo "Cleaning npm cache..."
    npm cache clean --force 2>/dev/null || true
fi

# Clean up cargo cache
if [ -d "$HOME/.cargo/registry/cache" ]; then
    echo "Cleaning cargo cache..."
    cargo cache --autoclean 2>/dev/null || true
fi

# Clean up temporary files
echo "Cleaning temporary files..."
rm -rf /tmp/* 2>/dev/null || true
rm -rf /var/tmp/* 2>/dev/null || true

# Clean up old logs (keep last 7 days)
echo "Cleaning old logs..."
journalctl --vacuum-time=7d

echo ""
echo "=== Cleanup Complete ==="

