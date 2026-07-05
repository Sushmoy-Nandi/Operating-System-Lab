#!/bin/bash
file1=$1
file2=$2
if diff "$file1" "$file2" > /dev/null; then
    echo "Files are identical."
else
    echo "Files differ."
fi
