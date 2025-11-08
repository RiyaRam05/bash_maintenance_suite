#!/usr/bin/env bash
set -euo pipefail
trap 'echo "[$(date "+%F %T")] ERROR at line $LINENO" >> "$LOG_FILE"; exit 1' ERR

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/../config/config.conf"

ALERT_FILE="$(dirname "$LOG_FILE")/alerts.txt"
TMP_MATCHES="/tmp/log_monitor_matches_$$.txt"

echo "[$(date "+%F %T")] Starting log monitor" >> "$LOG_FILE"

PATTERN="error|failed|segfault|panic"

for f in /var/log/syslog /var/log/messages /var/log/auth.log /var/log/kern.log /var/log/apache2/error.log; do
  [ -f "$f" ] || continue
  grep -iE "$PATTERN" "$f" >> "$TMP_MATCHES" || true
done

if [ -s "$TMP_MATCHES" ]; then
  echo "[$(date "+%F %T")] ALERT: Matches found -> saving to $ALERT_FILE" >> "$LOG_FILE"
  cp "$TMP_MATCHES" "$ALERT_FILE"
  if command -v mail >/dev/null 2>&1 && [ -n "${ADMIN_EMAIL:-}" ]; then
    mail -s "Log Alert on $(hostname)" "$ADMIN_EMAIL" < "$TMP_MATCHES"
    echo "[$(date "+%F %T")] Email sent to $ADMIN_EMAIL" >> "$LOG_FILE"
  fi
else
  echo "[$(date "+%F %T")] No issues found" >> "$LOG_FILE"
fi

rm -f "$TMP_MATCHES"
