#!/bin/bash
script_name=$1
if [ -f "$script_name" ]; then
    sudo cp "$script_name" /usr/local/bin/
    sudo chmod +x "/usr/local/bin/$script_name"
    echo "$script_name is now in your PATH."
else
    echo "Script file not found."
fi
