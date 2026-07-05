#!/bin/bash
arr=(5 3 8 1 9 2)
max=${arr[0]}
min=${arr[0]}
for el in "${arr[@]}"; do
    if [ $el -gt $max ]; then max=$el; fi
    if [ $el -lt $min ]; then min=$el; fi
done
echo "Max: $max, Min: $min"
