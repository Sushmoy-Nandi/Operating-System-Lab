#!/bin/bash
read -p "Enter new username: " username
sudo useradd -m "$username"
sudo passwd "$username"
sudo usermod -aG sudo "$username"
echo "User $username created and added to sudo group."
