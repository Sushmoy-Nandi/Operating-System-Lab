#!/bin/bash
arr=(10 25 35 40)
sum=0
for el in "${arr[@]}"; do
    sum=$((sum + el))
done
avg=$(echo "scale=2; $sum / ${#arr[@]}" | bc)
echo "Average: $avg"
