#!/bin/bash
read -p "File: " file
read -p "Permission Mode (e.g. 755): " mode
chmod "$mode" "$file"
echo "Permissions changed."
