#!/bin/bash

carpeta=$(dirname "$0")
script="$carpeta/subida_semanal.sh"

script=$(realpath "$script")

chmod +x "$script"
log="$(dirname "$script")/subida_semanal.log"
temporal="/tmp/cron_git_$$.txt"

crontab -l > "$temporal" 2>/dev/null
sed -i '/# subida-semanal-git/d' "$temporal"
echo "0 9 * * 1 $script >> $log 2>&1 # subida-semanal-git" >> "$temporal"
crontab "$temporal"
rm "$temporal"

echo "cron configurado cada lunes a las 9:00"
