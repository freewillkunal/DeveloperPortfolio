#!/bin/bash
# Author: Kunal Pal
# Description: Automated Compressed Folder Backup Script (Question 2B)

if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE_FOLDER="$1"

if [ ! -d "$SOURCE_FOLDER" ]; then
    echo "Error: Directory '$SOURCE_FOLDER' does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="$BACKUP_DIR/$ARCHIVE_NAME"

tar -czf "$ARCHIVE_PATH" -C "$(dirname "$SOURCE_FOLDER")" "$(basename "$SOURCE_FOLDER")"

FILE_SIZE=$(du -sh "$ARCHIVE_PATH" | awk '{print $1}')
echo "Success: Backup created at $ARCHIVE_PATH (Size: $FILE_SIZE)"

echo "[$TIMESTAMP] SUCCESS: Backed up '$SOURCE_FOLDER' to $ARCHIVE_NAME ($FILE_SIZE)" >> "$BACKUP_DIR/backup.log"
