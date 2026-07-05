#!/bin/bash
read -p "Email: " email
regex="^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,4}$"
if [[ $email =~ $regex ]]; then
    echo "Valid Email Format"
else
    echo "Invalid Email Format"
fi
