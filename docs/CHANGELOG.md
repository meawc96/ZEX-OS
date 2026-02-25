# ZEX OS Changelog

## v1.0.0 - Initial Professional Release (2026-02-25)

### Added
- Complete live-build configuration for Kali Linux
- Custom ZSH shell environment with ZEX branding
- GRUB boot theme with ZEX visual identity
- Plymouth boot splash screen configuration
- Package lists organized by category:
  - Core system packages
  - Network security tools
  - Web application security tools
  - Digital forensics tools
- Build automation scripts
- Post-installation hooks for customization
- Documentation (BUILD.md)

### Features
- Based on Kali Linux Rolling
- XFCE desktop environment
- ZSH with custom prompt and plugins
- Auto-suggestions and syntax highlighting
- Custom ZEX commands (zexscan, zexrecon, zexupdate, zexstatus)
- Professional dark theme with neon blue accents

### Build System
- Automated build script with dependency checking
- Clean rebuild capability
- SHA256 checksum generation
- Configurable build variants (XFCE, KDE, GNOME)
- Multiple output formats (ISO, USB, Netboot)
