#!/bin/bash

validate_parameters() {
    [[ $# -ne 3 ]] && error_exit "Нужно 3 параметра"
    [[ ! "$folder_chars" =~ ^[a-zA-Z]{1,7}$ ]] && error_exit "Неверный формат параметра 1"
    [[ ! "$file_chars" =~ ^[a-zA-Z]{1,7}\.[a-zA-Z]{1,3}$ ]] && error_exit "Неверный формат параметра 2"
    [[ ! "$3" =~ ^[0-9]+Mb$ ]] && error_exit "Неверный формат параметра 3"
    [[ $file_size_mb -lt 1 || $file_size_mb -gt 100 ]] && error_exit "Размер файла должен быть 1-100Mb"
}

error_exit() {
    echo "$1" >&2
    exit 1
}

check_free_space() {
    local free_gb=$(df -h / | awk 'NR==2 {print $4}' | sed 's/G//')
    [[ $(echo "$free_gb <= 1" | bc) -eq 1 ]] && {
        log_message "Достигнут лимит свободного места (1GB осталось)"
        exit 0
    }
}
