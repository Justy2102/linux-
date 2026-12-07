#!/bin/bash

SOURCE_DIR="$HOME/projects"
BACKUP_DIR="$HOME/backups"
LOG_FILE="$BACKUP_DIR/backup.log"

LOG_TIME=$(date +'%Y-%m-%d %H:%M:%S')
FILE_TIME=$(date +'%Y%m%d_%H%M%S')
BACKUP_FILE="$BACKUP_DIR/projects_${FILE_TIME}.tar.gz"

mkdir -p "$BACKUP_DIR"

if tar -czf "$BACKUP_FILE" -C "$HOME" "projects" 2>dev>null; then
  echo "$LOG_TIME SUCCESS $BACKUP_FILE" >> "$LOG_FILE"
else
  echo "$LOG_TIME FAILED $BACKUP_FILE" >> "$LOG_FILE"
fi
