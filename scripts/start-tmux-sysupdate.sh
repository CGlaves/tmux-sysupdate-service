#!/usr/bin/env bash
set -euo pipefail

SESSION_NAME="sysupdate"

# Do nothing if the session is already running
if /usr/bin/tmux has-session -t "$SESSION_NAME" 2>/dev/null; then
    exit 0
fi

# Create detached session named sysupdate
/usr/bin/tmux new-session -d -s "$SESSION_NAME"

# Split horizontal pane running htop
/usr/bin/tmux split-window -t "$SESSION_NAME" -h 'htop'

# Split full-height vertical pane running journalctl piped to lnav
/usr/bin/tmux split-window -t "$SESSION_NAME" -v -f 'journalctl -f -o json | lnav'

# Focus back on the initial main pane
/usr/bin/tmux select-pane -t "${SESSION_NAME}:0.0"
