
#!/bin/bash

# Check if Waybar is running
if pgrep -x "waybar" > /dev/null; then
    # If running, kill it
    pkill -x "waybar"
else
    # If not running, start it in the background
    nohup waybar >/dev/null 2>&1 &
fi

