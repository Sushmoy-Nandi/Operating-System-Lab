#!/bin/bash
read -p "Enter directory to scan: " dir
file_count=$(find "$dir" -type f | wc -l)
echo "Total files in $dir: $file_count"
