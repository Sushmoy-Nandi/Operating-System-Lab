#!/bin/bash
echo "Enter a string:"
read str
length=${#str}
count=0
for ((i=0; i<length; i++))
do
    ch=${str:i:1}
    if [ "$ch" = "a" ] || [ "$ch" = "e" ] || [ "$ch" = "i" ] || [ "$ch" = "o" ] || [ "$ch" = "u" ]; then
count=$((count + 1))
    fi
done
echo "Number of vowels: $count"

