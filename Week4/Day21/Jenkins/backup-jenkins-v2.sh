
#!/bin/bash
set -euo pipefail

# Day 21 - Jenkins Backup

JENKINS_HOME="/var/lib/jenkins"
BACKUP_DIR="/tmp/pathnex-day21-jenkins-backups"
TIMESTAMP=$(date +%Y%m%d-%H%M%S)
BACKUP_FILE="$BACKUP_DIR/jenkins-backup-$TIMESTAMP.tar.gz"

echo "Starting Jenkins backup..."

# Verify Jenkins home exists
if [ ! -d "$JENKINS_HOME" ]; then
    echo "ERROR: Jenkins home directory not found."
    exit 1
fi

# Create backup directory
mkdir -p "$BACKUP_DIR"

# Stop Jenkins for a consistent filesystem backup
sudo systemctl stop jenkins

# Ensure Jenkins is restarted even if the archive command fails
restart_jenkins() {
    sudo systemctl start jenkins
}
trap restart_jenkins EXIT

# Create compressed backup
sudo tar -czf "$BACKUP_FILE" \
    -C /var/lib jenkins

# Restore Jenkins service
sudo systemctl start jenkins
trap - EXIT

# Set backup ownership to current user
sudo chown "$(id -u):$(id -g)" "$BACKUP_FILE"

# Verify archive integrity
tar -tzf "$BACKUP_FILE" > /dev/null

echo "Backup completed successfully."
echo "Backup file: $BACKUP_FILE"
ls -lh "$BACKUP_FILE"
