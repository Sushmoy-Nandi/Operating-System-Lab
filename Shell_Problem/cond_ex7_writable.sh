#!/bin/bash
read -p "File Path: " f
if [ -w "$f" ]; then
    echo "$f is writable"
else
    echo "$f is not writable"
fi
