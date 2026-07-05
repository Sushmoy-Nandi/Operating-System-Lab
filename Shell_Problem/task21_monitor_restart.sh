#!/bin/bash
proc="cron"
while true; do
    if ! pgrep "$proc" > /dev/null; then
        echo "$proc crashed! Restarting..."
        sudo systemctl start "$proc"
    fi
    sleep 5
done
