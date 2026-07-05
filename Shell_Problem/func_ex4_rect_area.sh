#!/bin/bash
calc_rect_area() {
    local len=$1
    local width=$2
    echo $((len * width))
}
area=$(calc_rect_area 10 5)
echo "Rectangle Area: $area"
