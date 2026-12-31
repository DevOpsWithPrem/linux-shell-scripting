#!/bin/bash

echo "================================"
echo "       FILE BACKUP SCRIPT"
echo "================================"

SOURCE_DIR="./myfiles"
BACKUP_DIR="./backups"

mkdir -p "$SOURCE_DIR"
mkdir -p "$BACKUP_DIR"

echo "Creating Backup..."

BACKUP_FILE="$BACKUP_DIR/backup-$(date +%Y%m%d-%H%M%S).tar.gz"

if tar -czf "$BACKUP_FILE" "$SOURCE_DIR"; then
    echo "Backup Created Successfully!"
    echo "Backup Location: $BACKUP_FILE"
else
    echo "Backup Failed!"
    exit 1
fi

echo "DevOpsWithPrem"
