#!/bin/bash

# =============================================
# macOS Home Backup Script (Optimized & Resumable)
# =============================================

# --- CONFIGURATION ---
BACKUP_DRIVE="/Volumes/robs_backup"
BACKUP_DIR="$BACKUP_DRIVE/rdrew_macbook_backup"
EXCLUDE_FILE="$HOME/scripts/backup_script/rsync-excludes.txt"

# Check if the backup drive is mounted
if [ ! -d "$BACKUP_DRIVE" ]; then
  echo "ERROR: Backup drive not found at $BACKUP_DRIVE"
  echo "Is the external drive plugged in and mounted?"
  exit 1
fi

# Create the backup folder if it doesn't exist
mkdir -p "$BACKUP_DIR"

echo "=== Home directory backup started at $(date) ==="
echo "Source: $HOME/"
echo "Destination: $BACKUP_DIR/"
echo "Using excludes from: $EXCLUDE_FILE"
echo "------------------------------------------------"

# Run rsync with your exclude file, exFAT timestamp window, and resume support
/usr/local/bin/rsync -rltv --progress --partial --modify-window=2 \
  --exclude-from="$EXCLUDE_FILE" \
  "$HOME/" "$BACKUP_DIR/"

echo "------------------------------------------------"
echo "=== Backup finished at $(date) ==="
echo "Backup location: $BACKUP_DIR"
echo "You can now safely eject the drive."
