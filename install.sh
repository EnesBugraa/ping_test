#!/usr/bin/env bash
set -euo pipefail

# Defaults
SCRIPT_SRC="./ping_monitor.sh"
SERVICE_SRC="./systemd/ping-monitor.service"
TIMER_SRC="./systemd/ping-monitor.timer"

# Target paths
SCRIPT_DST="/usr/local/bin/ping_monitor.sh"
SERVICE_DST="/etc/systemd/system/ping-monitor.service"
TIMER_DST="/etc/systemd/system/ping-monitor.timer"


if [ "$EUID" -ne 0 ]; then
  echo "Please run as root (sudo ./install.sh)" >&2
  exit 1
fi

install -m 0755 -D "$SCRIPT_SRC" "$SCRIPT_DST"

install -m 0644 -D "$SERVICE_SRC" "$SERVICE_DST"
install -m 0644 -D "$TIMER_SRC"   "$TIMER_DST"

# Daemon reload + timer enable
systemctl daemon-reload
systemctl enable --now ping-monitor.timer

systemctl start ping-monitor.service || true

echo "Installed."
systemctl status ping-monitor.timer --no-pager || true
echo "Log tail:"
tail -n 5 /var/log/ping_monitor.log 2>/dev/null || true
