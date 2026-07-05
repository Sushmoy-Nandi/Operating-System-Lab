#!/bin/bash
read -p "File: " file
read -p "New Owner: " owner
sudo chown "$owner" "$file"
echo "Owner of $file changed to $owner."
