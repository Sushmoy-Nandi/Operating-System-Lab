#!/bin/bash
echo "Enter file path:"
read file
if [ -e "$file" ]; then
    if [ -r "$file" ]; then
echo "Read permission: yes"
    else
echo "Read permission: no"
    fi
    if [ -w "$file" ]; then
echo "Write permission: yes"
    else
    fi
echo "Write permission: no"
    if [ -x "$file" ]; then
echo "Execute permission: yes"
    else
    fi
else
echo "Execute permission: no"
    echo "File does not exist."
fi
