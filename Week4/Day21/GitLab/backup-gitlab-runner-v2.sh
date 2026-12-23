
#!/bin/bash
set -euo pipefail

# Day 21 - GitLab Runner Configuration Backup

SOURCE_DIR="/etc/gitlab-runner"
BACKUP_DIR="/tmp/pathnex-day21-gitlab-backups"
TIMESTAMP=$(date +%Y%m%d-%H%M%S)
BACKUP_FILE="$BACKUP_DIR/gitlab-runner-backup-$TIMESTAMP.tar.gz"

echo "Starting GitLab Runner backup..."

# Verify source directory
if [ ! -f "$SOURCE_DIR/config.toml" ]; then
    echo "ERROR: GitLab Runner configuration not found."
    exit 1
fi

# Create backup directory with restricted permissions
sudo install -d -m 700 "$BACKUP_DIR"

# Back up configuration while preserving file permissions
sudo tar -czpf "$BACKUP_FILE" -C /etc gitlab-runner

# Restrict access because config.toml contains authentication tokens
sudo chmod 600 "$BACKUP_FILE"
sudo chown root:root "$BACKUP_FILE"

# Verify archive integrity
sudo tar -tzf "$BACKUP_FILE" > /dev/null

echo "GitLab Runner backup completed."
echo "Backup archive: $BACKUP_FILE"
sudo ls -lh "$BACKUP_FILE"
