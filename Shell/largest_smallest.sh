#!/bin/bash
arr=(5 3 8 1 9 2)
n=6
max=${arr[0]}
min=${arr[0]}
for ((i=1; i<n; i++))
do
 if [ ${arr[i]} -gt $max ]; then
max=${arr[i]}
 fi
 if [ ${arr[i]} -lt $min ]; then
min=${arr[i]}
 fi
done
echo "Largest number: $max"
echo "Smallest number: $min"
