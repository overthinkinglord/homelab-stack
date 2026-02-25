#!/bin/bash

DATE=$(date +%Y-%m-%d)
BACKUP_DIR="/opt/backups/$DATE"
LOG_FILE="/var/log/homelab-backup.log"

echo "[$DATE] Starting backup..." >> $LOG_FILE

# Create backup directory
mkdir -p $BACKUP_DIR

# List of volumes to backup
VOLUMES=("monitoring_grafana_data" "monitoring_prometheus_data" "monitoring_uptime_data" "traefik_acme")

for VOLUME in "${VOLUMES[@]}"; do
    echo "[$DATE] Backing up $VOLUME..." >> $LOG_FILE
    
    docker run --rm \
        -v $VOLUME:/data \
        -v $BACKUP_DIR:/backup \
        alpine tar czf /backup/$VOLUME.tar.gz -C /data . 2>> $LOG_FILE
    
    if [ $? -eq 0 ]; then
        echo "[$DATE] $VOLUME backed up successfully" >> $LOG_FILE
    else
        echo "[$DATE] ERROR: Failed to backup $VOLUME" >> $LOG_FILE
    fi
done

# Delete backups older than 14 days
find /opt/backups -type d -mtime +14 -exec rm -rf {} + 2>/dev/null

echo "[$DATE] Backup complete" >> $LOG_FILE
