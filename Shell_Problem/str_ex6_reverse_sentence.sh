#!/bin/bash
read -p "Sentence: " s
echo "$s" | awk '{for(i=NF;i>1;i--) printf "%s ",$i; print $1}'
