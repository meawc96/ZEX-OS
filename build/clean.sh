#!/bin/bash
# ZEX OS Clean Script v1.0.0 - Remove all build artifacts

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

echo "==========================================="
echo "  ZEX OS Build Cleanup"
echo "==========================================="

log_info() { echo "[*] $@"; }
log_success() { echo "${GREEN}[+]${NC} $@"; }

# Kill any running live-build processes
if pgrep -x "lb" > /dev/null; then
    log_info "Stopping live-build processes..."
    pkill -9 lb || true
fi

# Remove build directories  
log_info "Removing build directories..."

rm -rf "$PROJECT_ROOT/config" 2>/dev/null || true  
rm -rf "$PROJECT_ROOT/.tmp" 2>/dev/null || true  

# Show what's left  
echo ""
log_success "Cleanup complete!"
du -sh "$PROJECT_ROOT" 2>/dev/null || true
