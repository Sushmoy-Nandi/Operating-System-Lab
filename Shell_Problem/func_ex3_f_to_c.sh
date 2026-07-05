#!/bin/bash
f_to_c() {
    local f=$1
    local c=$(echo "scale=2; ($f - 32) * 5 / 9" | bc)
    echo "$c"
}
temp_c=$(f_to_c 98.6)
echo "Fahrenheit 98.6 to Celsius: $temp_c"
