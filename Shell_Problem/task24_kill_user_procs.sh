#!/bin/bash
read -p "User name: " target_user
sudo pkill -u "$target_user"
echo "All processes belonging to user $target_user terminated."
