#!/bin/bash
read -p "File to delete: " file
if [ -f "$file" ]; then
    rm "$file"
    echo "$file deleted."
else
    echo "File not found."
fi
