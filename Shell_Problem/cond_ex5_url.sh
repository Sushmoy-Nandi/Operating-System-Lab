#!/bin/bash
read -p "URL: " url
regex="^(https?://)?([a-zA-Z0-9.-]+)\.([a-zA-Z]{2,6})(/[a-zA-Z0-9._%+-]*)*$"
if [[ $url =~ $regex ]]; then
    echo "Valid URL Format"
else
    echo "Invalid URL Format"
fi
