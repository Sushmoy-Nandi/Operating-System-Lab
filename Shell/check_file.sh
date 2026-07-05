#!/bin/bash

echo "Enter file or directory name:"
read file

if [ -e "$file" ]
then
    echo "File exists."

    if [ -f "$file" ]
    then
        echo "It is a Regular File."
    elif [ -d "$file" ]
    then
        echo "It is a Directory."
    else
        echo "It is Some Other Type."
    fi
else
    echo "File does not exist."
fi
