#!/bin/bash
threshold=70.0
ps -eo pid,%mem --no-headers | while read pid mem; do
    if (( $(echo "$mem > $threshold" | bc -l) )); then
        echo "Killing PID $pid (Memory usage: $mem%)"
        kill -9 "$pid"
    fi
done
