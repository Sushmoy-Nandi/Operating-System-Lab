#!/bin/bash
read -p "File Path: " f
if [ -e "$f" ]; then
    echo "File exists"
else
    echo "File does not exist"
fi
