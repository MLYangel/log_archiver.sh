#!/bin/bash
DIR="$1"
DATE=$(date +%Y-%m-%d)
ARCHIVE="Logs_backup_$DATE.tar.gz"
find "$DIR" -name "*.log" -type f -mtime +7 -print | tar -czf "$ARCHIVE" --null -T -
if tar -tzf "$ARCHIVE" >/dev/null 2>&1; then
else
fi
