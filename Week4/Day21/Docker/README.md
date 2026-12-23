# Day 21 — Docker Volume Backup and Restore

## Objective
Perform a backup and restore exercise for a Redis Docker volume to demonstrate persistent data recovery.

## Environment
- Docker Engine
- Redis image: `redis:7-alpine`
- Backup utility image: `alpine:latest`
- Original container: `pathnex-day18-redis`
- Original volume: `docker_redis-data`

## Backup Script
File: `backup-redis-volume-v2.sh`

The script:
1. Verifies that the source Docker volume exists.
2. Creates a backup directory.
3. Mounts the original volume read-only.
4. Creates a compressed TAR.GZ archive.
5. Verifies archive integrity.

## Backup Location
`/tmp/pathnex-day21-docker-backups/`

Example archive:

`redis-volume-backup-20261223-171537.tar.gz`

Archive permissions: `600 root:root`

## Backup Contents
- `dump.rdb`
- `appendonlydir/appendonly.aof.1.base.rdb`
- `appendonlydir/appendonly.aof.1.incr.aof`
- `appendonlydir/appendonly.aof.manifest`

## Restore Procedure
A separate Docker volume was created:

`pathnex-day21-redis-restore`

The backup archive was extracted into this new volume without modifying the original volume.

## Recovery Verification
A temporary Redis container was started using the restored volume.

Container:

`pathnex-day21-redis-restore-test`

Verification results:
-  Backup archive created
-  Archive integrity verified
-  Backup permissions restricted
-  New restore volume created
-  Persistence files restored
-  Redis loaded RDB successfully
-  Redis loaded AOF successfully
-  Redis started successfully
- Redis PING returned PONG
-  Original Redis container remained running

## Important Observation
The original Redis database contained zero keys (`DBSIZE = 0`).

The recovery test demonstrates successful restoration and Redis startup using the persistence files. It does not demonstrate recovery of populated application data.

## Disaster Recovery Limitations
- Backups are stored under `/tmp`, which is temporary local storage.
- This exercise does not demonstrate off-site backup or recovery from complete host failure.
- Production backups should be copied to secure external storage.
- Redis backups should be tested regularly with representative application data.

## Conclusion
Successfully completed a Docker volume backup and isolated Redis restore exercise as part of the Day 21 disaster recovery practice.