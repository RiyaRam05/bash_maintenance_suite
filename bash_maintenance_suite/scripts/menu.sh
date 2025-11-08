#!/usr/bin/env bash
set -euo pipefail
PS3="Choose an option: "
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
options=("Run Backup" "Run Update & Cleanup" "Run Log Monitor" "Install cron job for backup" "Exit")
select opt in "${options[@]}"; do
  case $REPLY in
    1) bash "$SCRIPT_DIR/backup.sh"; break;;
    2) bash "$SCRIPT_DIR/update_cleanup.sh"; break;;
    3) bash "$SCRIPT_DIR/log_monitor.sh"; break;;
    4)
       echo "Enter cron schedule (e.g. '0 2 * * *' for daily 2AM):"
       read -r schedule
       entry="$schedule $SCRIPT_DIR/backup.sh >> $SCRIPT_DIR/../logs/cron_backup.log 2>&1"
       (crontab -l 2>/dev/null | grep -v -F "$SCRIPT_DIR/backup.sh" ; echo "$entry") | crontab -
       echo "Cron job installed: $entry"
       break
       ;;
    5) echo "Exiting"; exit 0;;
    *) echo "Invalid option.";;
  esac
done
