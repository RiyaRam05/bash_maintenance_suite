# Bash Maintenance Suite

## Overview
This project automates common Linux maintenance tasks using Bash scripts.
It performs backups, log monitoring, and system cleanup — either directly or through an interactive menu.

## Scripts Included
1. **backup.sh** – Creates compressed backups of a specified folder.
2. **update_cleanup.sh** – Runs system updates and cleans unnecessary files.
3. **log_monitor.sh** – Scans logs for errors and creates alerts.
4. **menu.sh** – Interactive menu for running scripts and scheduling backups.

## Configuration
Edit the file `config/config.conf` to customize:
- BACKUP_SOURCE → Folder to back up  
- BACKUP_DEST → Folder where backups are saved  
- KEEP_DAYS → Number of days to keep backups  
- LOG_FILE → Log file location  
- ADMIN_EMAIL → (Optional) Email for alerts  

## Usage
Run these commands:
    cd ~/bash_maintenance_suite
    chmod +x scripts/*.sh
    ./scripts/menu.sh

## Cron Example
To automate backups and log monitoring:
    0 2 * * * /home/riya/bash_maintenance_suite/scripts/backup.sh >> /home/riya/bash_maintenance_suite/logs/cron_backup.log 2>&1
    */15 * * * * /home/riya/bash_maintenance_suite/scripts/log_monitor.sh >> /home/riya/bash_maintenance_suite/logs/log_monitor_cron.log 2>&1

## Output Locations
- Backups → `backups/`
- Logs → `logs/suite.log`
- Alerts (if found) → `logs/alerts.txt`

## Author
**Riya Ram**  
B.Tech CSE, ITER Bhubaneswar  
Semester 7 – LinuxOS & LSP Capstone Project
