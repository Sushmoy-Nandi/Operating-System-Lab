#!/bin/bash
a=10; b=5; c=2
res1=$((a + b * c))
res2=$(((a + b) * c))
echo "a + b * c = $res1"
echo "(a + b) * c = $res2"
