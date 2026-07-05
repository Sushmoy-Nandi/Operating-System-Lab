#!/bin/bash
read -p "Enter Pattern: " pattern
read -p "Enter File: " file
if grep -q "$pattern" "$file"; then
    echo "Pattern found!"
    grep -n "$pattern" "$file"
else
    echo "Pattern not found."
fi
