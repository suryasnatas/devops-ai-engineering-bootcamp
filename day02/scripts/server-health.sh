#!/bin/bash

echo "=================================="
echo "      SERVER HEALTH REPORT"
echo "=================================="

echo "Hostname: $(hostname)"
echo "Date: $(date)"
echo "User: $(whoami)"

echo
echo "===== SYSTEM UPTIME ====="
uptime

echo
echo "===== CPU INFORMATION ====="
echo "Available CPU cores: $(nproc)"

echo
echo "===== MEMORY USAGE ====="
free -h

echo
echo "===== DISK USAGE ====="
df -h /

echo
echo "===== TOP CPU PROCESSES ====="
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6

echo
echo "===== TOP MEMORY PROCESSES ====="
ps -eo pid,comm,%cpu,%mem --sort=-%mem | head -n 6

echo
echo "===== NGINX SERVICE STATUS ====="

if systemctl is-active --quiet nginx; then
    echo "STATUS: Nginx is running"
else
    echo "WARNING: Nginx is not running"
fi

echo
echo "===== HTTP HEALTH CHECK ====="

if curl -fsS --max-time 5 http://localhost > /dev/null; then
    echo "STATUS: HTTP endpoint is healthy"
else
    echo "WARNING: HTTP health check failed"
fi

echo
echo "===== REPORT COMPLETED ====="
