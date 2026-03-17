#!/bin/bash

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"

"$SCRIPT_DIR/system_info.sh"

if [ "$#" -ne 4 ]; then
    echo "Использование: $0 <фон_названий> <цвет_шрифта_названий> <фон_значений> <цвет_шрифта_значений>"
    exit 1
fi

"$SCRIPT_DIR/display_info.sh" "$1" "$2" "$3" "$4"
rm -f system_info.txt