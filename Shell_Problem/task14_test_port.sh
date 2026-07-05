#!/bin/bash
read -p "Host: " host
read -p "Port: " port
if nc -z -v -w5 "$host" "$port" > /dev/null 2>&1; then
    echo "Port $port is open on $host"
else
    echo "Port $port is closed"
fi
