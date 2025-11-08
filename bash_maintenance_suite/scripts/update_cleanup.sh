#!/usr/bin/env bash
set -euo pipefail
trap 'echo "[$(date "+%F %T")] ERROR at line $LINENO" >> "$LOG_FILE"; exit 1' ERR

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/../config/config.conf"

echo "[$(date "+%F %T")] Starting update & cleanup" >> "$LOG_FILE"

if command -v apt >/dev/null 2>&1; then
  echo "[$(date "+%F %T")] Detected apt package manager" >> "$LOG_FILE"
  sudo apt update >> "$LOG_FILE" 2>&1
  # sudo apt -y upgrade >> "$LOG_FILE" 2>&1   # uncomment if you want full upgrade
  sudo apt -y autoremove >> "$LOG_FILE" 2>&1 || true
  sudo apt -y autoclean >> "$LOG_FILE" 2>&1 || true
else
  echo "[$(date "+%F %T")] No apt found. Skipping package update." >> "$LOG_FILE"
fi

find /tmp -type f -mtime +7 -delete 2>/dev/null || true

echo "[$(date "+%F %T")] Update & cleanup finished" >> "$LOG_FILE"
