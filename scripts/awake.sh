caffeinate -d & # Keeps display/system awake
while true; do
  osascript -e 'tell application "Microsoft Teams" to activate'
  osascript -e 'tell application "System Events" to keystroke "2" using {command down}' # Or another harmless shortcut
  sleep 300                                                                             # Every 5 minutes (Teams defaults to Away after 5 min inactivity)
done
