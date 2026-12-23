# Day 21 — GitLab Runner Backup and Restore

## Objective
Back up and verify the restoration of GitLab Runner configuration to support disaster recovery.

## Environment
- Operating System: Ubuntu 24.04 (WSL)
- GitLab Runner Version: 19.5.3
- Executor: Docker
- Configuration Directory: `/etc/gitlab-runner`

## Backup Script
File: `backup-gitlab-runner-v2.sh`

The script:
1. Checks whether the Runner configuration exists.
2. Creates a restricted backup directory.
3. Archives the GitLab Runner configuration.
4. Preserves file permissions and ownership.
5. Restricts backup archive permissions to `600`.
6. Verifies archive integrity.

## Backup Location
`/tmp/pathnex-day21-gitlab-backups/`

Example archive:

`gitlab-runner-backup-20261223-170204.tar.gz`

## Restore Verification
The backup was extracted into a separate temporary directory without modifying the live configuration.

Restore location:

`/tmp/pathnex-day21-gitlab-restore/`

Verified restored configuration:

`gitlab-runner/config.toml`

Verified permissions:

`600 root:root`


## Disaster Recovery Notes
- The backup contains sensitive Runner authentication credentials.
- Backup archives must be stored securely.
- The backup covers local Runner configuration, not the GitLab server, repositories, or CI/CD history.
- The backup is stored under `/tmp`, which is temporary local storage and not suitable as the only disaster recovery copy.
- The exposed Runner authentication token should be rotated by the GitLab registration owner.

## Conclusion
Successfully completed a local GitLab Runner configuration backup and isolated restore verification as part of the Day 21 disaster recovery exercise.