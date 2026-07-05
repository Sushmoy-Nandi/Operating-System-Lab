#!/bin/bash
while true; do
    clear
    echo "=== CPU & Memory Monitor ==="
    mpstat 1 1 | tail -n 1 | awk '{print "CPU Usage: " 100 - $NF "%"}'
    free -m | awk 'NR==2{printf "Memory Usage: %s/%sMB (%.2f%%)\n", $3,$2,$3*100/$2 }'
    sleep 2
done
