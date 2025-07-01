#!/bin/bash

source nginx.sh

LOG_DIR="access_logs"
mkdir -p "$LOG_DIR" && chmod 755 "$LOG_DIR"

for day in {1..5}; do
    log_file="$LOG_DIR/nginx_access_$(date +%Y%m%d -d "-$((5-day)) days").log"
    echo "Генерация лог-файла: $log_file"
    
    entries=$((RANDOM % 901 + 100))
    
    for ((i=1; i<=entries; i++)); do
        ip=$(generate_ip)
        timestamp=$(generate_timestamp $day)
        method=$(generate_method)
        url=$(generate_url)
        status=$(generate_status)
        bytes=$((RANDOM % 5000 + 500))
        referer=$(generate_referer)
        agent=$(generate_agent)
        
        echo "$ip - - $timestamp \"$method $url HTTP/1.1\" $status $bytes \"$referer\" \"$agent\"" >> "$log_file"
    done
    
    sort -t '[' -k 2 -o "$log_file" "$log_file"
done

echo "Генерация логов завершена. Создано 5 файлов в папке $LOG_DIR."