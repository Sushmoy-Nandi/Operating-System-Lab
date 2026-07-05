#!/bin/bash
read -p "Sentence: " s
read -p "Replace: " old
read -p "With: " new
echo "${s//$old/$new}"
