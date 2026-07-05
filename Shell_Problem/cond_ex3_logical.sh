#!/bin/bash
read -p "Enter Age: " age
read -p "Has ID Card? (y/n): " id
if [ $age -ge 18 ] && [ "$id" = "y" ]; then
    echo "Access Approved"
else
    echo "Access Denied"
fi
