#!/bin/bash

THRESHOLD=80

DISK_USAGE=$(df -P / | awk 'NR==2 {gsub(/%/, "", $5); print $5}')

echo "Current disk usage: ${DISK_USAGE}%"
echo "Alert threshold: ${THRESHOLD}%"

if [ "$DISK_USAGE" -ge "$THRESHOLD" ]; then
    echo "WARNING: Disk usage exceeds or meets threshold"
    exit 1
else
    echo "OK: Disk usage is within limits"
    exit 0
fi
