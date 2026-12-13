#!/bin/bash

# Project path
PROJECT_DIR="/home/ubuntu/linux-production-server-management"

# Backup directory
BACKUP_DIR="$PROJECT_DIR/backup"

# Backup filename with date and time
TIMESTAMP=$(date +%F-%H%M%S)
BACKUP_FILE="$BACKUP_DIR/linux-project-backup-$TIMESTAMP.tar.gz"

# Create compressed backup
tar -czf "$BACKUP_FILE" --exclude='./backup' -C "$PROJECT_DIR" .

echo "Backup created successfully: $BACKUP_FILE"
