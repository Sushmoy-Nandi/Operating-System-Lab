#!/bin/bash
read -p "Old Pattern: " old
read -p "New Pattern: " new
read -p "File: " file
sed -i "s/$old/$new/g" "$file"
echo "Replacement completed."
