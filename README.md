# tmux-sysupdate-service

[![Lint Shell Scripts](https://github.com/CGlaves/tmux-sysupdate-service/actions/workflows/shellcheck.yml/badge.svg?branch=main)](https://github.com/CGlaves/tmux-sysupdate-service/actions/workflows/shellcheck.yml)

A systemd service for Ubuntu Linux that automatically starts a detached root `tmux` session named `sysupdate` on boot, pre-configured with `htop` and a live JSON `journalctl` feed piped into `lnav`.

## Prerequisites

- Ubuntu Linux (systemd-based)
- `tmux`, `htop`, and `lnav` (the installer will offer to install any missing packages via `apt`)

## Deployment

1. Clone this repository to your server:
   ```bash
   git clone https://github.com/CGlaves/tmux-sysupdate-service.git
   cd tmux-sysupdate-service
   ```

2. Make the installer and uninstaller executable:
   ```bash
   chmod +x install.sh uninstall.sh scripts/start-tmux-sysupdate.sh
   ```

3. Run the installer with `sudo`:
   ```bash
   sudo ./install.sh
   ```

## Usage

Because the service runs as `root`, attach to the session with `sudo`:

```bash
sudo tmux attach -t sysupdate
```

To detach without closing the session, press `Ctrl + B`, then `D`.

## Maintenance

- **Check service status:**
  ```bash
  sudo systemctl status tmux-sysupdate.service
  ```

- **Restart the session:**
  ```bash
  sudo systemctl restart tmux-sysupdate.service
  ```

- **Update after editing the repo:**
  Pull the latest changes and re-run the installer, then restart the service:
  ```bash
  git pull
  sudo ./install.sh
  sudo systemctl restart tmux-sysupdate.service
  ```

- **View service logs (if the session fails to start):**
  ```bash
  sudo journalctl -u tmux-sysupdate.service -n 50 --no-pager
  ```

## Development & Linting

This repository uses GitHub Actions and [ShellCheck](https://www.shellcheck.net/) to automatically lint all shell scripts (`.sh`) on every push and pull request to `main`.

To run ShellCheck locally on Ubuntu before committing:

```bash
sudo apt install -y shellcheck
shellcheck install.sh uninstall.sh scripts/start-tmux-sysupdate.sh
```

## Removal

To stop the service, kill the `sysupdate` session, and remove all installed files from the system:

```bash
sudo ./uninstall.sh
```

🎁 test edit for testing fetch
