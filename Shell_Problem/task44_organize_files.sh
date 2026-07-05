#!/bin/bash
read -p "Directory to organize: " dir
if [ -d "$dir" ]; then
    cd "$dir" || exit
    for file in *; do
        if [ -f "$file" ]; then
            ext="${file##*.}"
            if [ "$ext" = "$file" ]; then
                ext="no_extension"
            fi
            mkdir -p "$ext"
            mv "$file" "$ext/"
        fi
    done
    echo "Directory organized successfully."
else
    echo "Invalid directory."
fi
