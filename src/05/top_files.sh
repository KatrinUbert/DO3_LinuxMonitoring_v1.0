#!/bin/bash

dir_path=$1

echo "TOP 10 files of maximum size arranged in descending order (path, size and type):"
find "$dir_path" -type f -exec du -h {} + 2>/dev/null | sort -hr | head -n 10 | awk '{
    file=$2
    split(file, parts, ".")
    ext=tolower(parts[length(parts)])
    if (ext ~ /^(conf|log|txt|sh|exe|zip|tar|gz|journal)$/) {
        type=ext
    } else if (file ~ /\/[^/]+$/) {
        type="regular"
    } else {
        type="unknown"
    }
    print NR " - " file ", " $1 ", " type
}'

echo "TOP 10 executable files of the maximum size arranged in descending order (path, size and MD5 hash of file):"
exec_files=$(find "$dir_path" -type f -executable 2>/dev/null | wc -l)
if [ "$exec_files" -eq 0 ]; then
    echo "No executable files found"
else
    find "$dir_path" -type f -executable -exec du -h {} + 2>/dev/null | sort -hr | head -n 10 | awk '{
        cmd = "md5sum " $2 " | cut -d\" \" -f1"
        cmd | getline hash
        close(cmd)
        print NR " - " $2 ", " $1 ", " hash
    }'
fi