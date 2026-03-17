#!/bin/bash

save_var() {
    echo "$1='$2'" >> system_info.txt
}

> system_info.txt

save_var "HOSTNAME" "$(hostname)"

timezone_name=$(timedatectl show --property=Timezone --value 2>/dev/null || echo "Unknown")
timezone_offset=$(date +%z)

if [[ $timezone_offset =~ ^([+-])([0-9]{2})([0-9]{2})$ ]]; then
    sign="${BASH_REMATCH[1]}"
    hours="${BASH_REMATCH[2]}"
    minutes="${BASH_REMATCH[3]}"
    timezone_offset_formatted="UTC $sign$hours:$minutes"
else
    timezone_offset_formatted="UTC 00:00"
fi

save_var "TIMEZONE" "$timezone_name $timezone_offset_formatted"

save_var "USER" "$(whoami)"
save_var "OS" "$(lsb_release -d | cut -f2)"
save_var "DATE" "$(date "+%d %B %Y %H:%M:%S")"

uptime_seconds=$(awk '{print int($1)}' /proc/uptime)
days=$((uptime_seconds / 86400))
hours=$(( (uptime_seconds % 86400) / 3600 ))
minutes=$(( (uptime_seconds % 3600) / 60 ))
save_var "UPTIME" "${days} days, ${hours} hours, ${minutes} minutes"
save_var "UPTIME_SEC" "${uptime_seconds}"

save_var "IP" "$(hostname -I | awk '{print $1}')"
save_var "MASK" "$(ip route | grep -m 1 'default' | awk '{print $3}')"
save_var "GATEWAY" "$(ip route | grep -m 1 'default' | awk '{print $3}')"

total_mem=$(grep MemTotal /proc/meminfo | awk '{print $2}')
free_mem=$(grep MemFree /proc/meminfo | awk '{print $2}')
used_mem=$((total_mem - free_mem))

save_var "RAM_TOTAL" "$(awk -v total=$total_mem 'BEGIN {printf "%.3f", total/1024/1024}') GB"
save_var "RAM_USED" "$(awk -v used=$used_mem 'BEGIN {printf "%.3f", used/1024/1024}') GB"
save_var "RAM_FREE" "$(awk -v free=$free_mem 'BEGIN {printf "%.3f", free/1024/1024}') GB"

disk_info=($(df -m / | awk 'NR==2{print $2,$3,$4}'))
total_mb=$(awk -v total=${disk_info[0]} 'BEGIN {printf "%.2f", total}')
used_mb=$(awk -v used=${disk_info[1]} 'BEGIN {printf "%.2f", used}')
free_mb=$(awk -v free=${disk_info[2]} 'BEGIN {printf "%.2f", free}')

save_var "SPACE_ROOT" "${total_mb} MB"
save_var "SPACE_ROOT_USED" "${used_mb} MB"
save_var "SPACE_ROOT_FREE" "${free_mb} MB"

echo "Данные успешно собраны:"