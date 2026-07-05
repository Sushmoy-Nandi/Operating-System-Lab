#!/bin/bash
for file in "$@"; do
    if [ -f "$file" ]; then
        echo "=== Content of $file ==="
        cat "$file"
        echo ""
    else
        echo "$file is not a valid file."
    fi
done
