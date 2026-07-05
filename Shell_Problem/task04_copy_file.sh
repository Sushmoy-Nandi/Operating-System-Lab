#!/bin/bash
src=$1
dest=$2
if [ -f "$src" ]; then
    cp "$src" "$dest"
    echo "Copied successfully to $dest"
else
    echo "Source file $src not found"
fi
