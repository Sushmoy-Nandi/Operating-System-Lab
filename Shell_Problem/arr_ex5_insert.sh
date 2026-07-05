#!/bin/bash
arr=(10 20 40 50)
arr=( "${arr[@]:0:2}" 30 "${arr[@]:2}" )
echo "After insertion: ${arr[@]}"
