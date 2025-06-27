#!/bin/bash

validate_parameters_count() {
    if [ $# -ne 6 ]; then
        echo "Ошибка: Необходимо 6 параметров." >&2
        exit 1
    fi
}

validate_all_parameters() {
    validate_absolute_path
    validate_folder_letters
    validate_file_letters
    validate_numbers
    validate_file_size
}

validate_absolute_path() {
    if [[ ! "$abs_path" =~ ^/ ]]; then
        echo "Ошибка: Параметр 1 должен быть абсолютным путем." >&2
        exit 1
    fi

    if [ ! -d "$abs_path" ]; then
        echo "Ошибка: Каталог $abs_path не существует." >&2
        exit 1
    fi
}

validate_folder_letters() {
    if [[ ! "$folder_letters" =~ ^[a-zA-Z]{1,7}$ ]]; then
        echo "Ошибка: Параметр 3 должен состоять из букв (не более 7 знаков)." >&2
        exit 1
    fi
}

validate_file_letters() {
    if [[ ! "$file_letters" =~ ^[a-zA-Z]{1,7}\.[a-zA-Z]{1,3}$ ]]; then
        echo "Ошибка: Параметр 5 должен быть в формате name.extension." >&2
        exit 1
    fi
}

validate_numbers() {
    if [[ ! "$num_folders" =~ ^[0-9]+$ ]] || [ "$num_folders" -eq 0 ]; then
        echo "Ошибка: Параметр 2 должен быть целым числом больше 0." >&2
        exit 1
    fi

    if [[ ! "$num_files" =~ ^[0-9]+$ ]] || [ "$num_files" -eq 0 ]; then
        echo "Ошибка: Параметр 4 должен быть целым числом больше 0." >&2
        exit 1
    fi
}

validate_file_size() {
    if [ "$file_size_kb" -lt 1 ] || [ "$file_size_kb" -gt 100 ]; then
        echo "Ошибка: Параметр 6 должен быть от 1 до 100." >&2
        exit 1
    fi
}

