#!/usr/bin/env bash
set -euo pipefail

SITE="${SITE:-google.com}"
LOGFILE="${LOGFILE:-/var/log/ping_monitor.log}"

mkdir -p "$(dirname "$LOGFILE")"

if [[ "${1:-}" == "--stats" ]]; then
  total=$( (wc -l < "$LOGFILE") 2>/dev/null || echo 0 )
  ok=$( (grep -c " - OK$" "$LOGFILE") 2>/dev/null || echo 0 )
  nok=$( (grep -c " - NOK$" "$LOGFILE") 2>/dev/null || echo 0 )
  echo "Ping Statistics"
  echo "Total: $total"
  echo "Succeeded (OK): $ok"
  echo "Failed (NOK): $nok"
  exit 0
fi

ts="$(date '+%Y-%m-%d %H:%M:%S')"

if getent hosts "$SITE" >/dev/null 2>&1 && ping -c1 -W2 "$SITE" >/dev/null 2>&1; then
  echo "$ts - OK" >> "$LOGFILE"
else
  echo "$ts - NOK" >> "$LOGFILE"
fi
