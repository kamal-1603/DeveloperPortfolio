#!/bin/bash
# Author: Kamal
# Roll No: 2601730315

if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

if [ ! -d "$1" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
FILENAME="backup_${TIMESTAMP}.tar.gz"

tar -czf "$BACKUP_DIR/$FILENAME" -C "$(dirname "$1")" "$(basename "$1")"

if [ $? -eq 0 ]; then
    SIZE=$(du -h "$BACKUP_DIR/$FILENAME" | awk '{print $1}')
    echo "Backup created successfully: $FILENAME"
    echo "Backup size: $SIZE"
    echo "$TIMESTAMP - SUCCESS - $FILENAME - $SIZE" >> "$BACKUP_DIR/backup.log"
else
    echo "Error: Backup failed."
    echo "$TIMESTAMP - FAILED - $FILENAME" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
