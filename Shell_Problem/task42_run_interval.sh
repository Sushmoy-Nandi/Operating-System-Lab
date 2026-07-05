#!/bin/bash
read -p "Enter command to run: " cmd
read -p "Interval in seconds: " interval
while true; do
    eval "$cmd"
    sleep "$interval"
done
