# Quick Start Guide

## 🚀 Apply All Optimizations (One Command)

```bash
cd ~/Projects/clean_linux
sudo bash apply-optimizations.sh
```

This single command will optimize your entire system!

## 📝 What Gets Optimized

### 1. Memory & Performance
- Swappiness reduced from 60 → 10 (less swapping)
- Cache pressure optimized (better file system performance)
- Dirty page ratios optimized (better write performance)
- Network buffer sizes increased

### 2. System Services
- Disables unnecessary services:
  - Bluetooth (if not used)
  - Avahi (network discovery)
  - CUPS (printing, if not used)
  - ModemManager (mobile broadband, if not used)

### 3. Disk Space
- Limits journal logs to 500MB (was 1.2GB+)
- Cleans package caches
- Removes unused packages
- Removes old snap revisions

### 4. Filesystem
- Adds `noatime` mount option (faster file access)
- Optimizes mount parameters

## 🔄 After Running

1. **Reboot** (recommended for full effect):
   ```bash
   sudo reboot
   ```

2. **Verify optimizations**:
   ```bash
   sysctl vm.swappiness        # Should show: 10
   journalctl --disk-usage     # Should show reduced size
   ```

## 🎨 Optional: Optimize Shell Configuration

```bash
# Backup current configs
cp ~/.bashrc ~/.bashrc.backup
cp ~/.profile ~/.profile.backup

# Apply optimized versions
cp ~/Projects/clean_linux/.bashrc.optimized ~/.bashrc
cp ~/Projects/clean_linux/.profile.optimized ~/.profile

# Reload
source ~/.bashrc
```

## 📁 Optional: Organize Home Directory

```bash
bash ~/Projects/clean_linux/organize-home.sh
```

## ⚠️ Before You Start

1. **Backup important data** (always good practice)
2. **Review services** in `optimize-services.sh` - disable only what you don't need
3. **Read the full README.md** for detailed information

## 🆘 Need Help?

- Check `README.md` for detailed documentation
- All scripts are well-commented
- Configuration files can be customized

## ✅ Expected Results

- **Faster boot time** (fewer services)
- **Less memory usage** (optimized swap)
- **More disk space** (cleaned caches)
- **Better performance** (optimized settings)
- **Cleaner system** (removed unused packages)

---

**Ready? Run:** `sudo bash apply-optimizations.sh`

