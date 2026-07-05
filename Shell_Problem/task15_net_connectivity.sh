#!/bin/bash
if ping -c 1 8.8.8.8 > /dev/null; then
    echo "Internet status: Connected"
else
    echo "Internet status: Disconnected"
fi
