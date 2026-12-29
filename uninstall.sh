#!/usr/bin/env bash
set -euo pipefail

# Ensure script is run as root
if [[ "$EUID" -ne 0 ]]; then
    echo "Error: Please run this script with sudo: sudo ./uninstall.sh"
    exit 1
fi

echo "Stopping and disabling tmux-sysupdate.service..."
systemctl disable --now tmux-sysupdate.service 2>/dev/null || true

echo "Removing installed files..."
rm -f /etc/systemd/system/tmux-sysupdate.service
rm -f /usr/local/bin/start-tmux-sysupdate.sh

echo "Reloading systemd daemon..."
systemctl daemon-reload
systemctl reset-failed 2>/dev/null || true

echo "Removal complete."

# VSCode edit