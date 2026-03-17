#!/bin/bash

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"

"$SCRIPT_DIR/system_info.sh"

"$SCRIPT_DIR/display_info.sh"

rm -f "$SCRIPT_DIR/system_info.txt"