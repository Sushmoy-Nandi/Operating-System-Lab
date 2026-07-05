#!/bin/bash
read -p "Process to stop: " proc
if pkill "$proc"; then
    echo "$proc stopped successfully."
else
    echo "Could not stop $proc (process might not be running)."
fi
