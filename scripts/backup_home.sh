#!/bin/bash

# Exit immediately if any command fails
set -e

# --- CONFIGURATION ---
EXTERNAL_NAME="robs_backup"
EXTERNAL_DRIVE="/Volumes/$EXTERNAL_NAME"
BACKUP_DIR="$EXTERNAL_DRIVE/rdrew_macbook_backup"

# 1. Verify the drive is connected
if [ ! -d "$EXTERNAL_DRIVE" ]; then
  echo "Error: External drive not found at $EXTERNAL_DRIVE"
  echo "Please ensure '$EXTERNAL_NAME' is plugged in and try again."
  exit 1
fi

echo "=========================================="
echo "Starting Full Home Directory Root Backup"
echo "Destination: $BACKUP_DIR"
echo "=========================================="

mkdir -p "$BACKUP_DIR"

# 2. Sync entire home directory, excluding application settings, caches, and trash
rsync -avh --progress ~ "$BACKUP_DIR/" \
  --exclude='.Trash*' \
  --exclude='Library/Caches' \
  --exclude='Library/Logs' \
  --exclude='Library/Saved Application State' \
  --exclude='Library/Containers' \
  --exclude='Library/Group Containers' \
  --exclude='Library/Application Support' \
  --exclude='Library/Preferences' \
  --exclude='/Users/rdrew/Rob_Drew_Sheet_Music_DB'

echo "=========================================="
echo "Backup completed successfully!"
echo "Your files are browsable directly at:"
echo "$BACKUP_DIR"
echo "=========================================="
