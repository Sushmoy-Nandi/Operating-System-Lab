#!/bin/bash
read -p "Num1: " a
read -p "Num2: " b
if [ $b -eq 0 ]; then
    echo "Error: Division by zero"
    exit 1
fi
echo "Quotient: $((a / b))"
