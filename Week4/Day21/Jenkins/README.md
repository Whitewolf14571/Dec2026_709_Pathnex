
# Day 21 - Jenkins Backup and Restore

## Objective
Implement and verify Jenkins backup and recovery.

## Environment
- Jenkins installed as a WSL systemd service.
- Jenkins Home: /var/lib/jenkins
- Backup directory: /tmp/pathnex-day21-jenkins-backups
- Restore test directory: /tmp/pathnex-day21-jenkins-restore

## Backup Implementation
Created backup-jenkins-v2.sh.

The script:
1. Verifies Jenkins home.
2. Creates a backup directory.
3. Stops Jenkins for a consistent filesystem backup.
4. Archives Jenkins home using tar and gzip.
5. Restarts Jenkins.
6. Verifies the archive.

## Backup Results
- Two backup archives created.
- Each archive approximately 214 MB.
- Archive integrity verification passed.
- Jenkins service status: active.

## Restore Verification
- Restored backup into a separate temporary directory.
- Restored data size: 278 MB.
- Verified plugins, secrets, users, workspace and job data.
- Confirmed Java Devops -cicd job directory exists.
- Original Jenkins installation was not overwritten.

## Outcome
Jenkins backup and isolated restore testing completed successfully.

## Important Note
The backup archives are currently stored under /tmp.
They are temporary local backups, not off-site disaster recovery copies.
For production disaster recovery, store encrypted backups in a separate durable location.
