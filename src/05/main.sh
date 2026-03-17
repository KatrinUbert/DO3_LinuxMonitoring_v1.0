#!/bin/bash

if [ $# -ne 1 ]; then
    echo "Usage: $0 <directory_path/>"
    exit 1
fi

dir_path=$1

if [[ "$dir_path" != */ ]]; then
    echo "Error: Directory path must end with '/'"
    exit 1
fi

if [ ! -d "$dir_path" ]; then
    echo "Error: Directory $dir_path does not exist"
    exit 1
fi

start_time=$(date +%s.%N)

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"

"$SCRIPT_DIR/count_folders.sh" "$dir_path"
echo
"$SCRIPT_DIR/count_files.sh" "$dir_path"
echo
"$SCRIPT_DIR/top_files.sh" "$dir_path"

end_time=$(date +%s.%N)
elapsed_time=$(echo "$end_time - $start_time" | bc | awk '{printf "%.2f", $0}')
echo "Script execution time (in seconds) = $elapsed_time"