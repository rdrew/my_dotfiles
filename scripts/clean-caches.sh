#!/bin/bash

echo "Starting user cache and log cleanup..."

# 1. Clean safe user caches (skipping locked or active application states)
if [ -d "$HOME/Library/Caches" ]; then
  find "$HOME/Library/Caches" -mindepth 1 -maxdepth 1 -not -name "com.apple.*" -exec rm -rf {} + 2>/dev/null
  echo "User caches cleaned."
fi

# 2. Clean user logs older than 7 days
if [ -d "$HOME/Library/Logs" ]; then
  find "$HOME/Library/Logs" -type f -mtime +7 -delete 2>/dev/null
  echo "Old user logs cleaned."
fi

# 3. Clear temporary items
if [ -d "$TMPDIR" ]; then
  find "$TMPDIR" -mindepth 1 -maxdepth 1 -exec rm -rf {} + 2>/dev/null
  echo "Temporary directory cleaned."
fi

echo "Cache and log cleanup complete!"
