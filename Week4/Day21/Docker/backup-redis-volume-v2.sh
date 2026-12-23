#!/bin/bash
set -euo pipefail

# Day 21 - Redis Docker Volume Backup

SOURCE_VOLUME="docker_redis-data"
BACKUP_DIR="/tmp/pathnex-day21-docker-backups"
TIMESTAMP=$(date +%Y%m%d-%H%M%S)
BACKUP_FILE="$BACKUP_DIR/redis-volume-backup-$TIMESTAMP.tar.gz"

echo "Starting Redis volume backup..."

# Verify source volume exists
docker volume inspect "$SOURCE_VOLUME" >/dev/null

# Create backup directory
mkdir -p "$BACKUP_DIR"

# Back up volume contents using a temporary Alpine container
docker run --rm \
    -v "$SOURCE_VOLUME":/source:ro \
    -v "$BACKUP_DIR":/backup \
    alpine:latest \
    sh -c "tar -czpf /backup/$(basename "$BACKUP_FILE") -C /source ."
# Verify backup archive
tar -tzf "$BACKUP_FILE" >/dev/null

echo "Redis volume backup completed successfully."
echo "Backup file: $BACKUP_FILE"
ls -lh "$BACKUP_FILE"