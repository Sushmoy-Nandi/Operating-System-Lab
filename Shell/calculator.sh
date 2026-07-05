#!/bin/bash
echo "Enter first number:"
read a
echo "Enter operator (+, -, *, /):"
read op
echo "Enter second number:"
read b
if [ "$op" = "+" ]; then
    result=$((a + b))
elif [ "$op" = "-" ]; then
    result=$((a - b))
elif [ "$op" = "*" ]; then
    result=$((a * b))
elif [ "$op" = "/" ]; then
    if [ "$b" -eq 0 ]; then
        echo "Error: cannot divide by zero"
        exit 1
    fi
    result=$((a / b))
else
    echo "Invalid operator"
    exit 1
fi
echo "Result = $result"
