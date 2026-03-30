#!/bin/bash

# System Health Monitor Script
# This script checks essential system metrics and generates a report.

REPORT_FILE="system_health_report_$(date +%F).txt"

echo "========================================" > $REPORT_FILE
echo " System Health Report - $(date)" >> $REPORT_FILE
echo "========================================" >> $REPORT_FILE

# 1. Check Disk Space
echo -e "\n[+] Disk Space Usage:" >> $REPORT_FILE
df -h | grep -vE '^Filesystem|tmpfs|cdrom' | awk '{ print $5 " " $1 }' >> $REPORT_FILE

# 2. Check Memory Usage
echo -e "\n[+] Memory Usage:" >> $REPORT_FILE
free -m | awk 'NR==2{printf "Memory Usage: %s/%sMB (%.2f%%)\n", $3,$2,$3*100/$2 }' >> $REPORT_FILE

# 3. Check CPU Load
echo -e "\n[+] CPU Load Average:" >> $REPORT_FILE
uptime | awk -F'load average:' '{ print $2 }' >> $REPORT_FILE

# 4. Top 5 CPU Consuming Processes
echo -e "\n[+] Top 5 CPU Consuming Processes:" >> $REPORT_FILE
ps -eo pid,ppid,cmd,%mem,%cpu --sort=-%cpu | head -n 6 >> $REPORT_FILE

echo -e "\n========================================" >> $REPORT_FILE
echo " Report generation complete. Saved to $REPORT_FILE" >> $REPORT_FILE

# Output to terminal to let the user know it finished
echo "Health check complete! Please check the generated report: $REPORT_FILE"