# 🖥️ ZEX OS – Advanced Security Linux Distribution

<p align="center">
  <img src="branding/logos/ZEX-OS-Logo.svg" width="200" alt="ZEX OS Logo"/>
</p>

<p align="center">
  <a href="#features">Features</a> •
  <a href="#quick-start">Quick Start</a> •
  <a href="#building">Build Instructions</a> •
  <a href="#branding">Branding</a> •
  <a href="#documentation">Documentation</a>
</p>

---

## 📋 Overview

**ZEX OS** is a professional cybersecurity-focused Linux distribution built on Kali Linux with a futuristic visual identity, optimized performance, and advanced terminal experience.

### Key Characteristics:
| Attribute | Value |
|-----------|-------|
| **Base** | Kali Linux (Rolling Release) |
| **Architecture** | x64 |
| **Desktop Environment** | XFCE (Custom Themed) |
| **Default Shell** | ZSH (ZEX SHELL) |
| **Build System** | Kali Live Build |

---

## 🔥 Features

### 🎨 Custom Branding & Identity
- ✅ Custom GRUB Theme (Black + Neon Blue)
- ✅ Custom Plymouth Splash Screen
- ✅ Custom Login Screen (LightDM)
- ✅ Custom Icon Pack & Wallpapers
- ✅ Complete Kali branding removal/replacement

### 💻 ZEX Terminal Environment
```
┌─────────────────────────────────────────────────────────────┐
│ ██╗    ██╗███████╗██╗      ██████╗  ██████╗                   │
│ ██║    ██║██╔════╝██║     ╚════██╗ ╚═════                    │
│ ██║ █∧ ██║█████═▄▄█████████▄▄████████                       │
│ ╚═░▒▒═══░░░░══════════════════════════                     │
│                                                             │
│ [✓] Auto-suggestions enabled                               │
│ [✓] Syntax highlighting active                             │
│ [✓] ZSH v5.9                                               │
└─────────────────────────────────────────────────────────────┘


```

#### Built-in Commands:
```bash
zexscan     # Quick network scan interface  
zexrecon    # Reconnaissance toolkit launcher  
zexupdate   # System update utility  
zexstatus   # Display system status dashboard  
```

### 🎛️ ZEX Control Center GUI Interface for security tools including Metasploit Framework,Nmap,Wireshark,Burp Suite,Aircrack-ng,Hydra organized by category.

### 📊 Dashboard Terminal UI displaying real-time IP addresses,active network interfaces CPU/RAM usage metrics,and quick-launch tool shortcuts.

---

## 🚀 Quick Start

```bash


# Clone the repository to your Kali Linux system first before proceeding with any build operations.
git clone https://github.com/zexos/ZEX-OS.git && cd ZEXTools must be installed prior to running build scripts.
sudo apt-get update && sudo apt-get install live-build cdebootstrap kali-tools-ferretfr-cli 
chmod +x build/build-zex-os.sh && sudo ./build/build-zex-os.sh --variant xfce --type iso-hybrid


```

The ISO will be generated at: `./output/ZEx_OS-{version}-amd64.iso`

---

## 🏗️ Building from Source Requirements include an Ubuntu or Debian base system as the foundation for building images.

Kali Live Build must be installed via package manager dependencies including curl,wget git and rsync for downloading resources and synchronizing files plus at least 50GB of available disk space to accommodate compilation processes.

Building involves several sequential phases starting with cloning or extracting the repository onto your build machine then installing required packages through apt followed by executing one of three available build variants depending on whether you need an ISO image USB variant or netboot option before waiting for completion which typically requires multiple hours depending on hardware specifications.


```
After building completes you'll find output artifacts in their respective directories like ISO images in output/ along with SHA256 checksums for verification purposes while logs are preserved in logs/.
```

The directory structure organizes content across multiple folders beginning at root level where README.md provides documentation alongside LICENSE information plus CONTRIBUTING guidelines followed by config containing live-build configurations split between auto configuration settings and package lists specifying what gets included in different scenarios plus hooks allowing custom modifications during various boot stages theming options covering GRUB splash screens Plymouth animations LightDM login panels icon packs wallpapers desktop backgrounds panel layouts window manager settings terminal profiles shell customizations automation scripts helper utilities documentation wiki-style content API references changelog versioning history branding assets logos vector graphics icons PNG variations favicons fonts color schemes design guides.


```
For customization begin by editing config/package-lists/kali.list.chroot to add remove packages then modify config/includes.chroot/etc/skel/.zshrc adjusting shell preferences next customize branding/theme-* directories changing visual elements finally rebuild using appropriate command line arguments.
```

Security considerations apply since this distribution contains penetration testing tools intended strictly for educational purposes authorized security assessments within networks you own or have explicit permission to test against always comply with local regulations when using these capabilities never deploy against targets lacking proper authorization.


```
Future roadmap includes developing lighter weight editions optimized Pro variants alongside specialized Red Edition focused on red team operations Blue Edition designed specifically defensive security implementations additional details tracked through GitHub milestones.
```


