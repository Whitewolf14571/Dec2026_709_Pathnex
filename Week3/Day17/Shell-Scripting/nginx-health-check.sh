#!/bin/bash

LOG_FILE="/var/log/pathnex-nginx-health.log"

if ! systemctl is-active --quiet nginx; then
    echo "$(date): Nginx inactive. Restarting..." >> "$LOG_FILE"
    systemctl restart nginx
fi

if curl -fsS http://127.0.0.1 > /dev/null; then
    echo "$(date): Nginx HTTP health check passed." >> "$LOG_FILE"
else
    echo "$(date): Nginx HTTP health check failed." >> "$LOG_FILE"
    exit 1
fi
