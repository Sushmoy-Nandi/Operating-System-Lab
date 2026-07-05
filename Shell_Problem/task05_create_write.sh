#!/bin/bash
read -p "Enter File Name: " filename
read -p "Enter Text: " text
echo "$text" > "$filename"
echo "File created successfully."
