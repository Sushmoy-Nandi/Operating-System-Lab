#!/bin/bash
grade_system() {
    local score=$1
    if [ $score -ge 80 ]; then echo "A+";
    elif [ $score -ge 70 ]; then echo "A";
    elif [ $score -ge 60 ]; then echo "B";
    elif [ $score -ge 50 ]; then echo "C";
    else echo "F"; fi
}
grade=$(grade_system 75)
echo "Grade: $grade"
