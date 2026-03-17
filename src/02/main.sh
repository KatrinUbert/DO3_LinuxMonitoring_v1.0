#!/bin/bash

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"

"$SCRIPT_DIR/system_info.sh"

"$SCRIPT_DIR/display_info.sh"

read -p "Хотите сохранить данные в файл? (Y/N): " answer
case $answer in
    [Yy]* )
        "$SCRIPT_DIR/save_to_file.sh"
        ;;
    * )
        echo "Данные не сохранены"
        ;;
esac

rm -f system_info.txt