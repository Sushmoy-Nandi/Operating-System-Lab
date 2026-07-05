#!/bin/bash
echo "Enter a string:"
read str
length=${#str}
reversed=""
# go from last character to first
for ((i=length-1; i>=0; i--))
do
 reversed="$reversed${str:i:1}"
done
echo "Reversed string: $reversed"
