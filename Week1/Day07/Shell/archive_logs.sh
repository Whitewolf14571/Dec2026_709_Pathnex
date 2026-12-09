#!/bin/bash

set -e

LOG_DIR="/var/log"
BACKUP_DIR="$HOME/log-backups"
DATE=$(date +%Y-%m-%d_%H-%M-%S)

mkdir -p "$BACKUP_DIR"

tar -czf "$BACKUP_DIR/logs-$DATE.tar.gz" \
    -C "$LOG_DIR" .

echo "Log archive created successfully:"
echo "$BACKUP_DIR/logs-$DATE.tar.gz"