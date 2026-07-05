#!/bin/bash
proc="nginx"
if ! pgrep "$proc" > /dev/null; then
    sudo systemctl start "$proc"
    echo "$proc started."
else
    echo "$proc is already running."
fi
