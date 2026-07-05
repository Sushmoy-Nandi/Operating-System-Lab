#!/bin/bash
threshold=90
usage=$(df / | grep / | awk '{ print $5 }' | sed 's/%//g')
if [ "$usage" -gt "$threshold" ]; then
    echo "ALERT: Disk usage is critical at ${usage}%" | mail -s "Disk Alert" admin@example.com
fi
