#!/bin/bash
read -p "Number: " n
if [ $((n % 2)) -eq 0 ]; then
    echo "$n is Even"
else
    echo "$n is Odd"
fi
