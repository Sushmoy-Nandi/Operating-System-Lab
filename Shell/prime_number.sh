#!/bin/bash
echo "Enter a number:"
read n
is_
is_prime=1
# assume it's prime first (1 = true, 0 = false)
if [ "$n" -lt 2 ]; then
    is_prime=0
else
    for ((i=2; i<n; i++))
    do
if [ $((n % i)) -eq 0 ]; then
is_prime=0
break
fi
    done
fi
if [ "$is_prime" -eq 1 ]; then
    echo "$n is prime"
else
    echo "$n is not prime"
fi

