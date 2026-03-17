#!/bin/bash

map_color() {
    case $1 in
        1) echo "37" ;;
        2) echo "31" ;;
        3) echo "32" ;;
        4) echo "34" ;;
        5) echo "35" ;;
        6) echo "30" ;;
        *) echo "" ;;
    esac
}

map_bg_color() {
    case $1 in
        1) echo "47" ;;
        2) echo "41" ;;
        3) echo "42" ;;
        4) echo "44" ;;
        5) echo "45" ;;
        6) echo "40" ;;
        *) echo "" ;;
    esac
}

color_name() {
    case $1 in
        1) echo "white" ;;
        2) echo "red" ;;
        3) echo "green" ;;
        4) echo "blue" ;;
        5) echo "purple" ;;
        6) echo "black" ;;
        *) echo "default" ;;
    esac
}

CONFIG_FILE="config.conf"
declare -A config

if [ -f "$CONFIG_FILE" ]; then
    while IFS='=' read -r key value; do
        config["$key"]="$value"
    done < "$CONFIG_FILE"
fi

DEFAULT_COL1_BG=6
DEFAULT_COL1_FG=1
DEFAULT_COL2_BG=2
DEFAULT_COL2_FG=4

col1_bg=${config["column1_background"]:-$DEFAULT_COL1_BG}
col1_fg=${config["column1_font_color"]:-$DEFAULT_COL1_FG}
col2_bg=${config["column2_background"]:-$DEFAULT_COL2_BG}
col2_fg=${config["column2_font_color"]:-$DEFAULT_COL2_FG}

if [ "$col1_bg" -eq "$col1_fg" ] || [ "$col2_bg" -eq "$col2_fg" ]; then
    echo "Ошибка: Цвета фона и текста в одном столбце не должны совпадать"
    exit 1
fi

bg_name=$(map_bg_color "$col1_bg")
fg_name=$(map_color "$col1_fg")
bg_value=$(map_bg_color "$col2_bg")
fg_value=$(map_color "$col2_fg")

if [ ! -f "system_info.txt" ]; then
    echo "Ошибка: Файл system_info.txt не найден"
    exit 1
fi

declare -A sysinfo
while IFS='=' read -r key value; do
    value=${value//\"/}
    sysinfo["$key"]="$value"
done < "system_info.txt"

color_echo() {
    local bg=$1
    local fg=$2
    local text=$3
    if [ -z "$bg" ] || [ -z "$fg" ]; then
        echo -n "$text"
    else
        echo -e "\e[${bg};${fg}m${text}\e[0m"
    fi
}

echo -e "$(color_echo "$bg_name" "$fg_name" "HOSTNAME = ") $(color_echo "$bg_value" "$fg_value" "${sysinfo["HOSTNAME"]}")"
echo -e "$(color_echo "$bg_name" "$fg_name" "TIMEZONE = ") $(color_echo "$bg_value" "$fg_value" "${sysinfo["TIMEZONE"]}")"
echo -e "$(color_echo "$bg_name" "$fg_name" "USER = ") $(color_echo "$bg_value" "$fg_value" "${sysinfo["USER"]}")"
echo -e "$(color_echo "$bg_name" "$fg_name" "OS = ") $(color_echo "$bg_value" "$fg_value" "${sysinfo["OS"]}")"
echo -e "$(color_echo "$bg_name" "$fg_name" "DATE = ") $(color_echo "$bg_value" "$fg_value" "${sysinfo["DATE"]}")"
echo -e "$(color_echo "$bg_name" "$fg_name" "UPTIME = ") $(color_echo "$bg_value" "$fg_value" "${sysinfo["UPTIME"]}")"
echo -e "$(color_echo "$bg_name" "$fg_name" "UPTIME_SEC = ") $(color_echo "$bg_value" "$fg_value" "${sysinfo["UPTIME_SEC"]}")"
echo -e "$(color_echo "$bg_name" "$fg_name" "IP = ") $(color_echo "$bg_value" "$fg_value" "${sysinfo["IP"]}")"
echo -e "$(color_echo "$bg_name" "$fg_name" "MASK = ") $(color_echo "$bg_value" "$fg_value" "${sysinfo["MASK"]}")"
echo -e "$(color_echo "$bg_name" "$fg_name" "GATEWAY = ") $(color_echo "$bg_value" "$fg_value" "${sysinfo["GATEWAY"]}")"
echo -e "$(color_echo "$bg_name" "$fg_name" "RAM_TOTAL = ") $(color_echo "$bg_value" "$fg_value" "${sysinfo["RAM_TOTAL"]}")"
echo -e "$(color_echo "$bg_name" "$fg_name" "RAM_USED = ") $(color_echo "$bg_value" "$fg_value" "${sysinfo["RAM_USED"]}")"
echo -e "$(color_echo "$bg_name" "$fg_name" "RAM_FREE = ") $(color_echo "$bg_value" "$fg_value" "${sysinfo["RAM_FREE"]}")"
echo -e "$(color_echo "$bg_name" "$fg_name" "SPACE_ROOT = ") $(color_echo "$bg_value" "$fg_value" "${sysinfo["SPACE_ROOT"]}")"
echo -e "$(color_echo "$bg_name" "$fg_name" "SPACE_ROOT_USED = ") $(color_echo "$bg_value" "$fg_value" "${sysinfo["SPACE_ROOT_USED"]}")"
echo -e "$(color_echo "$bg_name" "$fg_name" "SPACE_ROOT_FREE = ") $(color_echo "$bg_value" "$fg_value" "${sysinfo["SPACE_ROOT_FREE"]}")"

echo
echo "Column 1 background = $( [ "$col1_bg" == "$DEFAULT_COL1_BG" ] && echo "default" || echo "$col1_bg" ) ($(color_name "$col1_bg"))"
echo "Column 1 font color = $( [ "$col1_fg" == "$DEFAULT_COL1_FG" ] && echo "default" || echo "$col1_fg" ) ($(color_name "$col1_fg"))"
echo "Column 2 background = $( [ "$col2_bg" == "$DEFAULT_COL2_BG" ] && echo "default" || echo "$col2_bg" ) ($(color_name "$col2_bg"))"
echo "Column 2 font color = $( [ "$col2_fg" == "$DEFAULT_COL2_FG" ] && echo "default" || echo "$col2_fg" ) ($(color_name "$col2_fg"))"