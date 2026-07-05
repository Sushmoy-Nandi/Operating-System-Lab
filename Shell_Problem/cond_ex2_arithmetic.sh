#!/bin/bash
read -p "Enter a: " a
read -p "Enter b: " b
read -p "Enter operator (+,-,*,/): " op
case $op in
    +) echo "Result: $((a+b))";;
    -) echo "Result: $((a-b))";;
    \*) echo "Result: $((a*b))";;
    /) echo "Result: $((a/b))";;
    *) echo "Invalid operator";;
esac
