#!/bin/bash
read -p "Process Name: " proc
if pgrep "$proc" > /dev/null; then
    echo "$proc is running (PID: $(pgrep "$proc" | xargs))"
else
    echo "$proc is not running."
fi
