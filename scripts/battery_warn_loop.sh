#!/bin/bash

# Wayland environment (matches your session)
export WAYLAND_DISPLAY=wayland-1
export DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/1000/bus
export DISPLAY=:0

BAT_PATH=/sys/class/power_supply/BAT0

while true; do
    BATTERY_LEVEL=$(cat "$BAT_PATH/capacity")
    STATUS=$(cat "$BAT_PATH/status")

    # Only warn if below 30% and not charging
    if [[ $BATTERY_LEVEL -lt 30 && $STATUS != "Charging" ]]; then
        notify-send -u critical "⚠️ Battery Low" "Battery is at ${BATTERY_LEVEL}%!"
    fi

    sleep 300  # 5 minutes
done
