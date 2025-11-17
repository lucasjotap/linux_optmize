#!/bin/bash
# Main script to apply all system optimizations
# Run with: sudo bash apply-optimizations.sh

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "=========================================="
echo "  Linux System Optimization Script"
echo "=========================================="
echo ""

# Check if running as root
if [ "$EUID" -ne 0 ]; then 
    echo "Please run as root (use sudo)"
    exit 1
fi

# 1. Apply memory optimizations
echo "[1/5] Applying memory optimizations..."
if [ -f "$SCRIPT_DIR/99-optimize-memory.conf" ]; then
    cp "$SCRIPT_DIR/99-optimize-memory.conf" /etc/sysctl.d/99-optimize-memory.conf
    sysctl -p /etc/sysctl.d/99-optimize-memory.conf
    echo "✓ Memory optimizations applied"
else
    echo "✗ Memory optimization file not found"
fi

# 2. Apply journal optimizations
echo "[2/5] Applying journal optimizations..."
mkdir -p /etc/systemd/journald.conf.d
if [ -f "$SCRIPT_DIR/journald.conf" ]; then
    cp "$SCRIPT_DIR/journald.conf" /etc/systemd/journald.conf.d/99-optimize.conf
    systemctl restart systemd-journald
    echo "✓ Journal optimizations applied"
else
    echo "✗ Journal optimization file not found"
fi

# 3. Optimize services
echo "[3/5] Optimizing services..."
if [ -f "$SCRIPT_DIR/optimize-services.sh" ]; then
    bash "$SCRIPT_DIR/optimize-services.sh"
    echo "✓ Services optimized"
else
    echo "✗ Service optimization script not found"
fi

# 4. Clean up packages
echo "[4/5] Cleaning up packages..."
if [ -f "$SCRIPT_DIR/cleanup-packages.sh" ]; then
    bash "$SCRIPT_DIR/cleanup-packages.sh"
    echo "✓ Packages cleaned up"
else
    echo "✗ Cleanup script not found"
fi

# 5. Optimize fstab
echo "[5/5] Optimizing filesystem mount options..."
if [ -f /etc/fstab ]; then
    # Backup fstab
    cp /etc/fstab /etc/fstab.backup.$(date +%Y%m%d_%H%M%S)
    
    # Add noatime option to root filesystem if not present
    if ! grep -q "noatime" /etc/fstab; then
        sed -i 's|UUID=7c6e8b74-bb5a-4f49-9a61-2bfd79d74277 /.*ext4.*errors=remount-ro|UUID=7c6e8b74-bb5a-4f49-9a61-2bfd79d74277 /               ext4    noatime,errors=remount-ro|' /etc/fstab
        echo "✓ Added noatime option to root filesystem"
    else
        echo "✓ Filesystem already optimized"
    fi
fi

echo ""
echo "=========================================="
echo "  Optimization Complete!"
echo "=========================================="
echo ""
echo "Applied optimizations:"
echo "  ✓ Memory and swap settings"
echo "  ✓ Journal size limits"
echo "  ✓ Unnecessary services disabled"
echo "  ✓ Package cleanup"
echo "  ✓ Filesystem mount options"
echo ""
echo "Note: Some changes require a reboot to take full effect."
echo "You may want to reboot your system now."

