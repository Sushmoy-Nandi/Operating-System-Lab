#!/bin/bash
calc_circle_area() {
    local r=$1
    echo "scale=4; 3.14159 * $r * $r" | bc
}
area=$(calc_circle_area 5)
echo "Circle Area: $area"
