#!/usr/bin/env bash
set -euo pipefail
trap 'echo "[$(date)] ERROR at line $LINENO" >> "$LOG_FILE"; exit 1' ERR

# load config
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/../config/config.conf"

mkdir -p "$BACKUP_DEST"
mkdir -p "$(dirname "$LOG_FILE")"

timestamp=$(date +"%F_%H-%M-%S")
hostname=$(hostname -s)
archive_name="${hostname}_backup_${timestamp}.tar.gz"
archive_path="${BACKUP_DEST%/}/$archive_name"

echo "[$(date '+%F %T')] Starting backup: $archive_name" >> "$LOG_FILE"

# Verify source exists
if [ ! -e "$BACKUP_SOURCE" ]; then
  echo "[$(date '+%F %T')] ERROR: BACKUP_SOURCE $BACKUP_SOURCE not found" >> "$LOG_FILE"
  exit 1
fi

# create tar preserving permissions
tar -czpf "$archive_path" -C "$(dirname "$BACKUP_SOURCE")" "$(basename "$BACKUP_SOURCE")"  >> "$LOG_FILE" 2>&1

echo "[$(date '+%F %T')] Backup created: $archive_path" >> "$LOG_FILE"

# rotate old backups
find "$BACKUP_DEST" -type f -name "*_backup_*.tar.gz" -mtime +"$KEEP_DAYS" -print -exec rm -f {} \; >> "$LOG_FILE" 2>&1 || true

echo "[$(date '+%F %T')] Backup finished" >> "$LOG_FILE"
