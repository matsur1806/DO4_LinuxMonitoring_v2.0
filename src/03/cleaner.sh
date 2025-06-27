#!/bin/bash

clean_by_log() {
    [ ! -f "$LOG_FILE" ] && { echo "Лог-файл не найден!"; exit 1; }

    echo "Удаление по лог-файлу..."
    while read -r line; do
        if [[ $line == CREATED* ]]; then
            local path=$(echo "$line" | awk '{print $3}')
            [ -e "$path" ] && rm -rf "$path" && echo "Удалено: $path"
        fi
    done < "$LOG_FILE"
}

clean_by_date() {
    if [ $# -lt 2 ]; then
        read -p "Введите начальную дату (YYYY-MM-DD HH:MM): " start_date
        read -p "Введите конечную дату (YYYY-MM-DD HH:MM): " end_date
    else
        start_date="$1 $2"
        end_date="$3 $4"
    fi

    echo "Удаление файлов созданных между $start_date и $end_date..."
    find / -type f -newermt "$start_date" ! -newermt "$end_date" 2>/dev/null | while read -r file; do
        if [[ "$(basename "$file")" =~ _[0-9]{6}\. ]]; then
            rm -f "$file" && echo "Удален файл: $file"
            local dir=$(dirname "$file")
            [ -d "$dir" ] && rmdir --ignore-fail-on-non-empty "$dir"
        fi
    done
}

clean_by_mask() {
    read -p "Введите маску имени (например: az_021121): " mask
    
    if [[ ! "$mask" =~ ^[a-zA-Z]+_[0-9]{6}$ ]]; then
        echo "Неверный формат маски! Должно быть: буквы_дата (пример: az_021121)"
        exit 1
    fi

    echo "Удаление по маске: $mask..."
    find / -type f -name "*${mask}*" 2>/dev/null | while read -r file; do
        rm -f "$file" && echo "Удален файл: $file"
    done
    
    find / -type d -name "*${mask}*" 2>/dev/null | while read -r dir; do
        rm -rf "$dir" && echo "Удалена папка: $dir"
    done
}
