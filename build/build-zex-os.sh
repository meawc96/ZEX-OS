#!/bin/bash
# ZEX OS Build Script v1.0.0
set -e

VERSION="v1.0.0"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
OUTPUT_DIR="$PROJECT_ROOT/output"
LOGS_DIR="$PROJECT_ROOT/logs"

print_banner() {
    clear
    echo "==========================================="
    echo "  ZEX OS v${VERSION} - Security Distribution"
    echo "==========================================="
}

log_info() { echo "[*] $@"; }
log_error() { echo "[!] Error: $@"; }

check_root(){
    if [[ $EUID -ne 0 ]]; then 
        print_banner 
        log_error "This script must be run as root!" 
        exit 1
    fi
}

command_exists() { which "$@" > /dev/null ; }

check_dependencies(){ 
    local missing_deps=()
    for pkg in live-build debootstrap rsync curl wget git fakeroot xorriso; do
        if ! command_exists $pkg; then 
            missing_deps+=($pkg)
        fi
    done
    
if [[ ${#missing_deps[@]} -gt 0 ]]; then 
log_error "Missing packages: ${missing_deps[*]}"
return 1  
fi  
}

setup_build_environment(){
mkdir -p "$PROJECT_ROOT/output"
mkdir -p "$PROJECT_ROOT/logs"
mkdir -p "$PROJECT_ROOT/.tmp"

log_info "Initializing live-build configuration..."

cd "$PROJECT_ROOT"

lb config \
    --architecture amd64 \
    --distribution kali-rolling \
    --variant xfce \
    --binary-images iso-hybrid \
    --bootloader grub \
    --iso-volume "ZEX-OS ${VERSION}" \
    --archive-areas "main contrib non-free non-free-firmware" \
    --apt-source-archives kali-rolling \
    --firmware-chroot true \
    --updates false \
    --security false

log_info "Setting up Kali mirror..."

cat > config/archives/kali.list.chroot << 'EOF'
deb http://http.kali.org/kali kali-rolling main contrib non-free non-free-firmware
EOF

log_info "Copying custom configurations..."

if [ -d "$PROJECT_ROOT/config/package-lists" ]; then
    cp -r "$PROJECT_ROOT/config/package-lists/"* config/package-lists/
fi

if [ -d "$PROJECT_ROOT/config/includes.chroot" ]; then
    cp -r "$PROJECT_ROOT/config/includes.chroot/"* config/
fi

log_info "Installing ZEX theming..."

# Create theming directories in config
mkdir -p config/includes.chroot/usr/share/plymouth/themes/ZEX-OS
mkdir -p config/includes.chroot/usr/share/grub/themes/ZEX-OS
mkdir -p config/includes.chroot/usr/share/backgrounds/zex
mkdir -p config/includes.chroot/usr/share/themes/ZEX-Dark
mkdir -p config/includes.chroot/usr/share/icons/ZEX-Icons
mkdir -p config/includes.chroot/usr/share/cursors/ZEX-Cursor

# Copy Plymouth theme
if [ -d "$PROJECT_ROOT/theming/plymouth" ]; then
    cp -r "$PROJECT_ROOT/theming/plymouth/"* config/includes.chroot/usr/share/plymouth/themes/ZEX-OS/
    log_info "  [+] Plymouth theme installed"
fi

# Copy GRUB theme
if [ -d "$PROJECT_ROOT/theming/grub" ]; then
    cp -r "$PROJECT_ROOT/theming/grub/"* config/includes.chroot/usr/share/grub/themes/ZEX-OS/
    log_info "  [+] GRUB theme installed"
fi

# Copy GTK theme
if [ -d "$PROJECT_ROOT/theming/gtk/ZEX-Dark" ]; then
    cp -r "$PROJECT_ROOT/theming/gtk/ZEX-Dark" config/includes.chroot/usr/share/themes/
    log_info "  [+] GTK theme installed"
fi

# Copy icons
if [ -d "$PROJECT_ROOT/theming/icons/ZEX-Icons" ]; then
    cp -r "$PROJECT_ROOT/theming/icons/ZEX-Icons" config/includes.chroot/usr/share/icons/
    log_info "  [+] Icon pack installed"
fi

# Copy cursor theme
if [ -d "$PROJECT_ROOT/theming/cursor/ZEX-Cursor" ]; then
    cp -r "$PROJECT_ROOT/theming/cursor/ZEX-Cursor" config/includes.chroot/usr/share/cursors/
    log_info "  [+] Cursor theme installed"
fi

# Copy wallpapers
if [ -d "$PROJECT_ROOT/theming/wallpapers" ]; then
    cp -r "$PROJECT_ROOT/theming/wallpapers/"* config/includes.chroot/usr/share/backgrounds/zex/
    log_info "  [+] Wallpapers installed"
fi

# Copy LightDM greeter
if [ -d "$PROJECT_ROOT/theming/lightdm/ZEX-greeter" ]; then
    mkdir -p config/includes.chroot/etc/lightdm
    cp "$PROJECT_ROOT/theming/lightdm/ZEX-greeter/lightdm-gtk-greeter.conf" config/includes.chroot/etc/lightdm/
    log_info "  [+] LightDM greeter installed"
fi

log_info "Build environment setup complete!"
}

run_live_build(){
log_info "Starting live-build process..."
log_info "This may take several hours..."

cd "$PROJECT_ROOT"

NPROC=$(nproc 2>/dev/null || echo 4)

lb build --jobs "$NPROC" 2>&1 | tee "$LOGS_DIR/build.log"

log_info "Build process completed!"
}

finalize_output(){
log_info "Finalizing output..."

if [ -f "$PROJECT_ROOT/binary.hybrid.iso" ]; then
    ISO_NAME="ZEX-OS-${VERSION}-amd64-${VARIANT}.iso"
    mv "$PROJECT_ROOT/binary.hybrid.iso" "$OUTPUT_DIR/$ISO_NAME"
    
    log_info "Generating SHA256 checksum..."
    sha256sum "$OUTPUT_DIR/$ISO_NAME" > "$OUTPUT_DIR/$ISO_NAME.sha256"
    
    echo ""
    echo "==========================================="
    echo "  Build Complete!"
    echo "==========================================="
    echo "ISO: $OUTPUT_DIR/$ISO_NAME"
    echo "SHA256: $OUTPUT_DIR/$ISO_NAME.sha256"
    echo ""
else
    log_error "ISO build failed! Check logs at $LOGS_DIR/build.log"
    exit 1
fi
}

cleanup_on_error(){
log_error "Build interrupted or failed... cleaning up..."
rm -rf "$PROJECT_ROOT/.tmp" 2>/dev/null || true
}

trap 'cleanup_on_error' ERR INT TERM

main(){
print_banner

check_root
check_dependencies
setup_build_environment
run_live_build
finalize_output
}

main "$@"
