#!/bin/bash
read -p "Enter Min: " min
read -p "Enter Max: " max
num=$(( RANDOM % (max - min + 1) + min ))
echo "Generated: $num"
