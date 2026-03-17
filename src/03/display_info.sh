#!/bin/bash

if [ ! -f "system_info.txt" ]; then
    echo "Ошибка: Файл system_info.txt не найден"
    exit 1
fi

if [ $# -ne 4 ]; then
    echo "Ошибка: Скрипт требует 4 параметра"
    echo "Пример использования: $0 1 2 3 4"
    exit 1
fi

for param in "$@"; do
    if [[ ! "$param" =~ ^[1-6]$ ]]; then
        echo "Ошибка: Параметры должны быть числами от 1 до 6"
        exit 1
    fi
done

if [ "$1" -eq "$2" ]; then
    echo "Ошибка: Цвет фона названий ($1) и цвет шрифта названий ($2) не должны совпадать"
    exit 1
fi

if [ "$3" -eq "$4" ]; then
    echo "Ошибка: Цвет фона значений ($3) и цвет шрифта значений ($4) не должны совпадать"
    exit 1
fi

map_color() {
    case $1 in
        1) echo "37" ;;
        2) echo "31" ;;
        3) echo "32" ;;
        4) echo "34" ;;
        5) echo "35" ;;
        6) echo "30" ;;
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
    esac
}

bg_name=$(map_bg_color "$1")
fg_name=$(map_color "$2")
bg_value=$(map_bg_color "$3")
fg_value=$(map_color "$4")

while IFS='=' read -r key value; do
    value=${value//\"/}
    printf -v "$key" "%s" "$value"
done < "system_info.txt"

color_echo() {
    local bg=$1
    local fg=$2
    local text=$3
    echo -e "\e[${bg};${fg}m${text}\e[0m"
}

echo -e "$(color_echo "$bg_name" "$fg_name" "HOSTNAME = ") $(color_echo "$bg_value" "$fg_value" "$HOSTNAME")"
echo -e "$(color_echo "$bg_name" "$fg_name" "TIMEZONE = ") $(color_echo "$bg_value" "$fg_value" "$TIMEZONE")"
echo -e "$(color_echo "$bg_name" "$fg_name" "USER = ") $(color_echo "$bg_value" "$fg_value" "$USER")"
echo -e "$(color_echo "$bg_name" "$fg_name" "OS = ") $(color_echo "$bg_value" "$fg_value" "$OS")"
echo -e "$(color_echo "$bg_name" "$fg_name" "DATE = ") $(color_echo "$bg_value" "$fg_value" "$DATE")"
echo -e "$(color_echo "$bg_name" "$fg_name" "UPTIME = ") $(color_echo "$bg_value" "$fg_value" "$UPTIME")"
echo -e "$(color_echo "$bg_name" "$fg_name" "UPTIME_SEC = ") $(color_echo "$bg_value" "$fg_value" "$UPTIME_SEC")"
echo -e "$(color_echo "$bg_name" "$fg_name" "IP = ") $(color_echo "$bg_value" "$fg_value" "$IP")"
echo -e "$(color_echo "$bg_name" "$fg_name" "MASK = ") $(color_echo "$bg_value" "$fg_value" "$MASK")"
echo -e "$(color_echo "$bg_name" "$fg_name" "GATEWAY = ") $(color_echo "$bg_value" "$fg_value" "$GATEWAY")"
echo -e "$(color_echo "$bg_name" "$fg_name" "RAM_TOTAL = ") $(color_echo "$bg_value" "$fg_value" "$RAM_TOTAL")"
echo -e "$(color_echo "$bg_name" "$fg_name" "RAM_USED = ") $(color_echo "$bg_value" "$fg_value" "$RAM_USED")"
echo -e "$(color_echo "$bg_name" "$fg_name" "RAM_FREE = ") $(color_echo "$bg_value" "$fg_value" "$RAM_FREE")"
echo -e "$(color_echo "$bg_name" "$fg_name" "SPACE_ROOT = ") $(color_echo "$bg_value" "$fg_value" "$SPACE_ROOT")"
echo -e "$(color_echo "$bg_name" "$fg_name" "SPACE_ROOT_USED = ") $(color_echo "$bg_value" "$fg_value" "$SPACE_ROOT_USED")"
echo -e "$(color_echo "$bg_name" "$fg_name" "SPACE_ROOT_FREE = ") $(color_echo "$bg_value" "$fg_value" "$SPACE_ROOT_FREE")"