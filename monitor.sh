#!/bin/bash

DATE=$(date +"%Y-%m-%d %H:%M:%S")
LOGFILE="$HOME/linux-monitoring/logs/system.log"

echo  "==============================" >>"$LOGFILE"
echo  "System Status  | $DATE"  >>  "$LOGFILE"
echo  "=============================="  >> "$LOGFILE"

echo "" >> "$LOGFILE"
echo "CPU Load:" >> "$LOGFILE"
uptime >> "$LOGFILE"

echo "" >> "$LOGFILE"
echo "Memory Usage:" >> "$LOGFILE"
free -h >> "$LOGFILE"

echo "" >> "$LOGFILE"
echo "Disk Usage:" >> "$LOGFILE"
df -h >> "$LOGFILE"

