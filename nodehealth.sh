
#!/bin/bash

# Node Health Check Script

REPORT_DIR="/opt/nodehealth/reports"
DATE=$(date +%F)
HOSTNAME=$(hostname -s)
REPORT="$REPORT_DIR/nodehealth_${HOSTNAME}_${DATE}.txt"

mkdir -p "$REPORT_DIR"

{
    echo "=================================="
    echo "        NODE HEALTH REPORT"
    echo "=================================="

    echo "Hostname: $HOSTNAME"
    echo "Date: $(date)"
    echo

    echo "========== UPTIME =========="
    uptime
    echo

    echo "========== CPU LOAD =========="
    cat /proc/loadavg
    echo

    echo "========== MEMORY USAGE =========="
    free -h
    echo

    echo "========== DISK USAGE =========="
    df -h
    echo

    echo "========== TOP PROCESSES =========="
    ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -11
    echo

    echo "========== FILESYSTEM INODES =========="
    df -ih
    echo

    echo "========== FAILED SYSTEMD SERVICES =========="
    if command -v systemctl >/dev/null 2>&1; then
        systemctl --failed --no-pager
    else
        echo "systemctl not available"
    fi

    echo
    echo "========== END OF REPORT =========="

} > "$REPORT" 2>&1

echo "Report generated: $REPORT"

# Upload report to S3

S3_BUCKET="nodehealth"

aws s3 cp "$REPORT" \
"s3://${S3_BUCKET}/daily-reports/${HOSTNAME}/"

if [ $? -eq 0 ]; then
    echo "Report successfully uploaded to S3"
else
    echo "ERROR: S3 upload failed"
    exit 1
fi

