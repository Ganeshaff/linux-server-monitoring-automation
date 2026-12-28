#!/bin/bash

echo "========================================"
echo "       LINUX SERVER HEALTH REPORT"
echo "========================================"

echo "Date: $(date)"
echo "Hostname: $(hostname)"

echo ""
echo "----- SYSTEM UPTIME -----"
uptime -p

echo ""
echo "----- CPU LOAD -----"
cat /proc/loadavg

echo ""
echo "----- MEMORY USAGE -----"
free -h

echo ""
echo "----- DISK USAGE -----"
df -h / /mnt/c /mnt/d

echo ""
echo "----- SERVICE STATUS -----"
echo "Docker: $(systemctl is-active docker)"
echo "Cron: $(systemctl is-active cron)"

echo ""
echo "----- MONITORING SERVICES -----"

for port in 9100 9090 3000
do
    if curl -fsS --max-time 5 "http://127.0.0.1:$port/metrics" -o /dev/null
    then
        echo "Port $port: Metrics endpoint reachable"
    else
        echo "Port $port: Metrics endpoint check failed"
    fi
done

echo ""
echo "========================================"
echo "       HEALTH CHECK COMPLETED"
echo "========================================"
