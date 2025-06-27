#!/bin/bash

validate_date() {
    local date="$1"
    if ! [[ "$date" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}\ [0-9]{2}:[0-9]{2}$ ]]; then
        echo "Неверный формат даты! Используйте: YYYY-MM-DD HH:MM"
        exit 1
    fi
}

check_root() {
    [ "$(id -u)" -ne 0 ] && { echo "Требуются права root!"; exit 1; }
}
