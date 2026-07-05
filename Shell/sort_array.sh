#!/bin/bash
arr=(5 3 8 1 9 2)
n=6
# Bubble sort: repeatedly compare neighbors and swap if out of order
for ((i=0; i<n; i++))
do
    for ((j=0; j<n-1; j++))
    do
        if [ ${arr[j]} -gt ${arr[j+1]} ]; then
            # swap
            temp=${arr[j]}
            arr[j]=${arr[j+1]}
            arr[j+1]=$temp
        fi
    done
done
echo "Sorted array:"
echo "${arr[@]}"

