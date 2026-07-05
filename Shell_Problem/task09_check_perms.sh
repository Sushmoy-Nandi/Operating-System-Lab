#!/bin/bash
read -p "Enter File: " file
if [ -e "$file" ]; then
    ls -l "$file"
else
    echo "File not found."
fi
