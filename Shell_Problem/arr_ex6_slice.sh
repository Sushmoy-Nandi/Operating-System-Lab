#!/bin/bash
arr=(10 20 30 40 50 60)
slice=("${arr[@]:1:4}")
echo "Sliced Array: ${slice[@]}"
