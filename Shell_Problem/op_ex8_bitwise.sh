#!/bin/bash
read -p "Num1: " a
read -p "Num2: " b
echo "AND: $((a & b))"
echo "OR:  $((a | b))"
echo "XOR: $((a ^ b))"
