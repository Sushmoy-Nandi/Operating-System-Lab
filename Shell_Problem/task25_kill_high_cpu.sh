#!/bin/bash
threshold=80.0
ps -eo pid,%cpu --no-headers | while read pid cpu; do
    if (( $(echo "$cpu > $threshold" | bc -l) )); then
        echo "Killing PID $pid (CPU usage: $cpu%)"
        kill -9 "$pid"
    fi
done
