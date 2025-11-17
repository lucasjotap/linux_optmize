# Linux System Optimization Guide

This directory contains comprehensive optimization scripts and configurations to improve your Linux system's performance, organization, and resource usage.

## 📋 Overview

The optimizations included here focus on:
- **Memory Management**: Optimized swap and cache settings for systems with limited RAM
- **Service Management**: Disabling unnecessary services to reduce resource usage
- **System Cleanup**: Removing unused packages and cleaning caches
- **Filesystem Optimization**: Better mount options for improved performance
- **Shell Configuration**: Optimized and organized bash configuration files

## 🚀 Quick Start

### Apply All Optimizations

Run the main optimization script (requires sudo):

```bash
cd ~/Projects/clean_linux
sudo bash apply-optimizations.sh
```

This script will:
1. Apply memory and swap optimizations
2. Configure journal size limits
3. Disable unnecessary services
4. Clean up unused packages
5. Optimize filesystem mount options

### Individual Scripts

You can also run individual optimization scripts:

#### 1. Memory Optimizations
```bash
sudo cp 99-optimize-memory.conf /etc/sysctl.d/
sudo sysctl -p /etc/sysctl.d/99-optimize-memory.conf
```

#### 2. Journal Optimization
```bash
sudo mkdir -p /etc/systemd/journald.conf.d
sudo cp journald.conf /etc/systemd/journald.conf.d/99-optimize.conf
sudo systemctl restart systemd-journald
```

#### 3. Service Optimization
```bash
sudo bash optimize-services.sh
```

#### 4. Package Cleanup
```bash
sudo bash cleanup-packages.sh
```

## 📁 Files Description

### Configuration Files

- **`99-optimize-memory.conf`**: System memory and swap optimizations
  - Reduces swappiness from 60 to 10 (better for limited RAM)
  - Optimizes cache pressure and dirty page ratios
  - Network and filesystem optimizations

- **`journald.conf`**: Systemd journal size limits
  - Limits journal to 500MB (system) and 100MB (user)
  - Keeps only 7 days of logs
  - Enables compression

### Scripts

- **`apply-optimizations.sh`**: Main script that applies all optimizations
- **`optimize-services.sh`**: Disables unnecessary services (Bluetooth, Avahi, CUPS, etc.)
- **`cleanup-packages.sh`**: Removes unused packages and cleans caches

### Shell Configuration

- **`.bashrc.optimized`**: Enhanced bash configuration with:
  - Better history management (5000 entries)
  - Useful aliases and functions
  - Conditional loading of environment variables
  - Performance optimizations

- **`.profile.optimized`**: Optimized profile with:
  - Clean PATH management (removes duplicates)
  - Conditional environment variable loading
  - Better organization

## 🔧 Manual Configuration

### Apply Optimized Shell Configuration

1. Backup your current files:
```bash
cp ~/.bashrc ~/.bashrc.backup
cp ~/.profile ~/.profile.backup
```

2. Apply optimized versions:
```bash
cp ~/Projects/clean_linux/.bashrc.optimized ~/.bashrc
cp ~/Projects/clean_linux/.profile.optimized ~/.profile
```

3. Reload your shell:
```bash
source ~/.bashrc
```

### Services That Will Be Disabled

The `optimize-services.sh` script disables these services (you can modify it):

- **bluetooth.service**: Bluetooth support (disable if not using Bluetooth)
- **avahi-daemon.service**: Network service discovery (disable if not needed)
- **cups.service** & **cups-browsed.service**: Printing services (disable if not using printers)
- **ModemManager.service**: Mobile broadband (disable if not using)
- **kerneloops.service**: Automatic crash reporting (optional)

To re-enable a service later:
```bash
sudo systemctl enable <service-name>
sudo systemctl start <service-name>
```

## 📊 Expected Improvements

After applying these optimizations, you should see:

- **Reduced Memory Usage**: Lower swappiness means less swapping
- **Faster Boot Time**: Fewer services to start
- **More Disk Space**: Cleaned caches and limited journal size
- **Better Performance**: Optimized filesystem and network settings
- **Cleaner System**: Removed unused packages

## ⚠️ Important Notes

1. **Backup First**: Always backup your configuration files before making changes
2. **Review Services**: Check which services you actually need before disabling them
3. **Reboot Recommended**: Some changes require a reboot to take full effect
4. **Test After Changes**: Verify that your system works correctly after optimizations

## 🔍 Verification

After applying optimizations, verify the settings:

```bash
# Check memory settings
sysctl vm.swappiness
sysctl vm.vfs_cache_pressure

# Check journal size
journalctl --disk-usage

# Check disabled services
systemctl list-unit-files --state=disabled | grep -E "(bluetooth|avahi|cups|ModemManager)"

# Check disk space
df -h
```

## 🛠️ Maintenance

Run the cleanup script periodically to keep your system clean:

```bash
sudo bash cleanup-packages.sh
```

This will:
- Remove orphaned packages
- Clean package caches
- Remove old snap revisions
- Clean temporary files
- Vacuum old journal logs

## 📝 Customization

All configuration files are well-commented. You can customize them based on your needs:

- **Memory settings**: Adjust in `99-optimize-memory.conf` based on your RAM size
- **Journal size**: Modify limits in `journald.conf`
- **Services**: Edit `optimize-services.sh` to disable/enable specific services
- **Shell config**: Customize `.bashrc.optimized` and `.profile.optimized` for your workflow

## 🐛 Troubleshooting

If something doesn't work after optimization:

1. **Restore backups**:
```bash
sudo cp /etc/fstab.backup.* /etc/fstab
```

2. **Re-enable services**:
```bash
sudo systemctl enable <service-name>
sudo systemctl start <service-name>
```

3. **Remove optimizations**:
```bash
sudo rm /etc/sysctl.d/99-optimize-memory.conf
sudo rm /etc/systemd/journald.conf.d/99-optimize.conf
sudo sysctl -p
```

## 📚 Additional Resources

- [Linux Performance Tuning](https://www.kernel.org/doc/Documentation/sysctl/)
- [Systemd Journal Configuration](https://www.freedesktop.org/software/systemd/man/journald.conf.html)
- [Bash Configuration Guide](https://www.gnu.org/software/bash/manual/)

---

**Note**: These optimizations are designed for Ubuntu 22.04 LTS. Adjustments may be needed for other distributions.

