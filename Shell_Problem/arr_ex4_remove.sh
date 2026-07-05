#!/bin/bash
arr=(10 20 30 40 50)
unset 'arr[2]'
arr=("${arr[@]}")
echo "After removal: ${arr[@]}"
