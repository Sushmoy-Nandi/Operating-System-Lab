#!/bin/bash
read -p "Current name: " old
read -p "New name: " new
if [ -f "$old" ]; then
    mv "$old" "$new"
    echo "Renamed to $new"
else
    echo "$old does not exist."
fi
