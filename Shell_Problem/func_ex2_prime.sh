#!/bin/bash
check_prime() {
    local n=$1
    if [ $n -lt 2 ]; then echo "Not Prime"; return; fi
    for ((i=2; i*i<=n; i++)); do
        if [ $((n % i)) -eq 0 ]; then
            echo "Not Prime"
            return
        fi
    done
    echo "Prime"
}
check_prime 29
