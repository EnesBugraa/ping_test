# Ping Monitor (systemd timer, every 10 minutes)

Simple Bash script + systemd timer that pings a host every 10 minutes and appends `TIMESTAMP - OK|NOK` to `/var/log/ping_monitor.log`.

## Files
- `ping_monitor.sh` — main script (default target: `google.com`, log: `/var/log/ping_monitor.log`)
- `systemd/ping-monitor.service` — oneshot service that runs the script
- `systemd/ping-monitor.timer` — schedules the service every 10 minutes
- `install.sh` — installer (setups the system and timer)

## Install
```bash
sudo ./install.sh

