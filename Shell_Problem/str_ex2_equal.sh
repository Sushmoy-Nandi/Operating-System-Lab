#!/bin/bash
read -p "Str1: " s1
read -p "Str2: " s2
if [ "$s1" = "$s2" ]; then
    echo "Strings match"
else
    echo "Strings mismatch"
fi
