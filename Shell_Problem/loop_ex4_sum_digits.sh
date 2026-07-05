#!/bin/bash
read -p "Number: " n
sum=0
temp=$n
while [ $temp -gt 0 ]; do
    digit=$((temp % 10))
    sum=$((sum + digit))
    temp=$((temp / 10))
done
echo "Sum of digits of $n is: $sum"
