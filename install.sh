#!/usr/bin/env bash
set -euo pipefail

# Ensure script is run as root
if [[ "$EUID" -ne 0 ]]; then
    echo "Error: Please run this script with sudo: sudo ./install.sh"
    exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Checking required dependencies (tmux, htop, lnav)..."
MISSING_PKGS=()
for cmd in tmux htop lnav; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
        MISSING_PKGS+=("$cmd")
    fi
done

if [[ ${#MISSING_PKGS[@]} -gt 0 ]]; then
    echo "Missing packages: ${MISSING_PKGS[*]}"
    read -rp "Install them now via apt? [Y/n]: " confirm
    if [[ "$confirm" =~ ^[Yy]?$ ]]; then
        apt-get update && apt-get install -y "${MISSING_PKGS[@]}"
    else
        echo "Installation aborted. Please install the missing packages first."
        exit 1
    fi
fi

echo "Installing startup script to /usr/local/bin/start-tmux-sysupdate.sh..."
install -o root -g root -m 0755 "$SCRIPT_DIR/scripts/start-tmux-sysupdate.sh" /usr/local/bin/start-tmux-sysupdate.sh

echo "Installing systemd service to /etc/systemd/system/tmux-sysupdate.service..."
install -o root -g root -m 0644 "$SCRIPT_DIR/systemd/tmux-sysupdate.service" /etc/systemd/system/tmux-sysupdate.service

echo "Reloading systemd, enabling, and starting tmux-sysupdate.service..."
systemctl daemon-reload
systemctl enable --now tmux-sysupdate.service

echo "Done! Attach to the session anytime with: sudo tmux attach -t sysupdate"
