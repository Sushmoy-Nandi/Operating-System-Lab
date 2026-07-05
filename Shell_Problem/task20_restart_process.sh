#!/bin/bash
read -p "Service to restart: " service
sudo systemctl restart "$service"
echo "$service restarted."
