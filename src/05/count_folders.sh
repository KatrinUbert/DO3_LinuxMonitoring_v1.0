#!/bin/bash

dir_path=$1

total_folders=$(find "$dir_path" -type d 2>/dev/null | wc -l)
echo "Total number of folders (including all nested ones) = $total_folders"

echo "TOP 5 folders of maximum size arranged in descending order (path and size):"
du -h "$dir_path" 2>/dev/null | sort -hr | head -n 5 | awk '{print NR " - " $2 ", " $1}'