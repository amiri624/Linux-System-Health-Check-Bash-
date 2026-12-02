#!/bin/bash

# Linux System Health Check
# Author: Meisam Amiri

echo "===================================="
echo "       LINUX SYSTEM HEALTH CHECK"
echo "===================================="

echo ""
echo "[1] HOSTNAME"
hostname

echo ""
echo "[2] SYSTEM UPTIME"
uptime -p

echo ""
echo "[3] CPU INFORMATION"
lscpu | grep -E "Model name|CPU\(s\):" | head -n 2

echo ""
echo "[4] MEMORY USAGE"
free -h

echo ""
echo "[5] DISK USAGE"
df -h --output=source,size,used,avail,pcent,target

echo ""
echo "[6] TOP 5 PROCESSES"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6

echo ""
echo "[7] NETWORK INFORMATION"
ip -brief address

echo ""
echo "===================================="
echo "       HEALTH CHECK COMPLETED"
echo "===================================="
