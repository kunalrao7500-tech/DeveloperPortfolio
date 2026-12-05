#!/bin/bash
# Author: Kunal Yadav (Roll No. 2601420002)
# Description: Creates a timestamped .tar.gz backup of a folder and logs the result.
# Usage: ./backup.sh <folder>

if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE="$1"

if [ ! -d "$SOURCE" ]; then
    echo "Error: folder '$SOURCE' does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
LOG_FILE="$BACKUP_DIR/backup.log"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
FILENAME="backup_${TIMESTAMP}.tar.gz"
DEST="$BACKUP_DIR/$FILENAME"

if tar -czf "$DEST" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")" 2>/dev/null; then
    SIZE=$(du -h "$DEST" | cut -f1)
    echo "Backup successful!"
    echo "File: $FILENAME"
    echo "Size: $SIZE"
    echo "$(date +"%Y-%m-%d %H:%M:%S") SUCCESS: $FILENAME ($SIZE) from $SOURCE" >> "$LOG_FILE"
else
    echo "Error: backup failed."
    echo "$(date +"%Y-%m-%d %H:%M:%S") FAILED: backup of $SOURCE" >> "$LOG_FILE"
    exit 1
fi
