#!/bin/bash

REPORT_FILE="ShellScripts/audit_report_$(date +%Y%m%d).log"

echo "==========================================" > "$REPORT_FILE"
echo "SYSTEM AUDIT REPORT - $(date)" >> "$REPORT_FILE"
echo "==========================================" >> "$REPORT_FILE"

echo -e "\n[1] Logged-in User: $(whoami)" >> "$REPORT_FILE"
echo "[2] Kernel Info: $(uname -s -r)" >> "$REPORT_FILE"

echo -e "\n[3] Running Processes:" >> "$REPORT_FILE"
ps -ef | head -n 6 >> "$REPORT_FILE"

echo -e "\n[4] Disk Usage Check:" >> "$REPORT_FILE"
df -h / >> "$REPORT_FILE"

echo -e "\nAudit completed successfully. Saved to $REPORT_FILE."
cat "$REPORT_FILE"
