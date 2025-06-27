#!/bin/bash

set -e

source helpers.sh
source clean_methods.sh

LOG_FILE="sandwich_revenge.log"

main() {
    if [ $# -lt 1 ]; then
        echo "Использование: $0 <метод> [доп. параметры]"
        echo "Методы:"
        echo "  1 - Удаление по лог-файлу"
        echo "  2 - Удаление по дате создания"
        echo "  3 - Удаление по маске имени"
        exit 1
    fi

    local method=$1
    shift

    case $method in
        1) clean_by_log ;;
        2) clean_by_date "$@" ;;
        3) clean_by_mask ;;
        *) echo "Неверный метод"; exit 1 ;;
    esac

    echo "Очистка завершена успешно!"
}

main "$@"
