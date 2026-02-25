# ZEX OS v1.0.0 - Build Documentation

## Prerequisites

Before building ZEX OS, ensure you have:

1. **Kali Linux** (rolling release) installed as the base system
2. At least **50GB** of free disk space
2. **Root/sudo** access
3. Internet connection for package downloads

## Installing Build Dependencies

```
bash
sudo apt update
sudo apt install -y live-build cdebootstrap debootstrap rsync curl wget git fakeroot xorriso syslinux-utils isolinux
```

## Quick Start

### 1. Clone the Repository

```
bash
git clone https://github.com/zexteam/zex-os.git
cd zex-os
```

### 2. Run the Build

```
bash
sudo ./build/build-zex-os.sh
```

The build process will:
- Initialize live-build configuration
- Install base Kali packages
- Apply ZEX customizations (themes, ZSH, branding)
- Create the ISO image

### 3. Output

After build completes (may take several hours), find your ISO at:
```
output/ZEX-OS-v1.0.0-amd64-xfce.iso
```

## Build Options

### Variants
- `--variant xfce` (default) - Lightweight XFCE desktop
- `--variant kde` - Full KDE Plasma desktop
- `--variant gnome` - GNOME desktop

### Build Types
- `--type iso-hybrid` (default) - Bootable ISO
- `--type usb` - USB installer
- `--type netboot` - Network boot

## Project Structure

```
ZEX-OS/
├── build/
│   ├── build-zex-os.sh    # Main build script
│   └── clean.sh           # Clean build artifacts
├── config/
│   ├── auto/              # Live-build auto config
│   ├── hooks/             # Custom build hooks
│   ├── includes.chroot/  # Files to include in ISO
│   └── package-lists/    # Package definitions
├── theming/
│   ├── grub/             # GRUB theme
│   └── plymouth/         # Boot splash
├── docs/                  # Documentation
└── README.md
```

## Customization

### Adding Packages

Edit `config/package-lists/kali.list.chroot` or create new category lists.

### Customizing ZSH

Edit `config/includes.chroot/etc/skel/.zshrc`

### Changing Themes

- GRUB: Edit `theming/grub/theme.txt`
- Plymouth: Edit `theming/plymouth/`

## Troubleshooting

### Build Fails with Missing Packages

```
bash
sudo apt install -y <missing-package>
```

### ISO Too Large

Reduce package lists in `config/package-lists/`

### Slow Build

Use `--jobs` flag or increase parallel jobs in build script

## License

ZEX OS is provided as-is for educational and authorized security testing purposes.
