#!/bin/bash
echo "Enter a string:"
read str
length=${#str}
reversed=""
for ((i=length-1; i>=0; i--))
do
    reversed="$reversed${str:i:1}"
done
if [ "$str" = "$reversed" ]; then
    echo "$str is a palindrome"
else
    echo "$str is not a palindrome"
fi

