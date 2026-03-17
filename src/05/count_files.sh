#!/bin/bash

dir_path=$1

total_files=$(find "$dir_path" -type f 2>/dev/null | wc -l)
echo "Total number of files = $total_files"

conf_files=$(find "$dir_path" -type f -name "*.conf" 2>/dev/null | wc -l)
text_files=$(find "$dir_path" -type f -exec file {} \; 2>/dev/null | grep -c "text")
exec_files=$(find "$dir_path" -type f -executable 2>/dev/null | wc -l)
log_files=$(find "$dir_path" -type f -name "*.log" 2>/dev/null | wc -l)
archive_files=$(find "$dir_path" -type f \( -name "*.zip" -o -name "*.tar" -o -name "*.gz" \) 2>/dev/null | wc -l)
symlinks=$(find "$dir_path" -type l 2>/dev/null | wc -l)

echo "Number of:"
echo "Configuration files (with the .conf extension) = $conf_files"
echo "Text files = $text_files"
echo "Executable files = $exec_files"
echo "Log files (with the extension .log) = $log_files"
echo "Archive files = $archive_files"
echo "Symbolic links = $symlinks"