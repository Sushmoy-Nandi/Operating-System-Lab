#!/bin/bash
host="google.com"
if ping -c 1 -W 2 "$host" > /dev/null; then
    echo "$host is reachable"
else
    echo "$host is offline"
fi
