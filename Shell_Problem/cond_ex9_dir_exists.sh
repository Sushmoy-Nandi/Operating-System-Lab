#!/bin/bash
read -p "Directory Path: " d
if [ -d "$d" ]; then
    echo "Directory exists"
else
    echo "Directory does not exist"
fi
