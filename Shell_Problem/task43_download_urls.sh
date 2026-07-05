#!/bin/bash
url_list="urls.txt"
if [ -f "$url_list" ]; then
    while read -r url; do
        if [ ! -z "$url" ]; then
            echo "Downloading $url..."
            wget -q "$url"
        fi
    done < "$url_list"
    echo "All downloads completed."
else
    echo "URL list file not found."
fi
