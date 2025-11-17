#!/bin/bash
# Script to disable unnecessary services for better resource usage
# Run with: sudo bash optimize-services.sh

set -e

echo "=== Optimizing System Services ==="
echo "This script will disable services that are typically not needed"
echo ""

# Services to disable (uncomment the ones you don't need)
# Bluetooth - disable if you don't use Bluetooth devices
if systemctl is-enabled bluetooth.service >/dev/null 2>&1; then
    echo "Disabling Bluetooth service..."
    systemctl disable bluetooth.service
    systemctl stop bluetooth.service
fi

# Avahi (mDNS/DNS-SD) - disable if you don't need network service discovery
if systemctl is-enabled avahi-daemon.service >/dev/null 2>&1; then
    echo "Disabling Avahi daemon service..."
    systemctl disable avahi-daemon.service
    systemctl stop avahi-daemon.service
fi

# CUPS - disable if you don't use printers
if systemctl is-enabled cups.service >/dev/null 2>&1; then
    echo "Disabling CUPS service..."
    systemctl disable cups.service
    systemctl stop cups.service
fi

if systemctl is-enabled cups-browsed.service >/dev/null 2>&1; then
    echo "Disabling CUPS browsed service..."
    systemctl disable cups-browsed.service
    systemctl stop cups-browsed.service
fi

# ModemManager - disable if you don't use mobile broadband
if systemctl is-enabled ModemManager.service >/dev/null 2>&1; then
    echo "Disabling ModemManager service..."
    systemctl disable ModemManager.service
    systemctl stop ModemManager.service
fi

# Kerneloops - disable if you don't need automatic crash reporting
if systemctl is-enabled kerneloops.service >/dev/null 2>&1; then
    echo "Disabling kerneloops service..."
    systemctl disable kerneloops.service
    systemctl stop kerneloops.service
fi

echo ""
echo "=== Service Optimization Complete ==="
echo "Note: You can re-enable any service later with:"
echo "  sudo systemctl enable <service-name>"
echo "  sudo systemctl start <service-name>"

