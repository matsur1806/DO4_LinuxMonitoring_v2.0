#!/bin/bash

generate_string() {
    local letters=$1
    local min_len=${2:-4}
    local max_len=${3:-10}

    local unique_letters=""
    for ((i=0; i<${#letters}; i++)); do
        char="${letters:$i:1}"
        if [[ ! "$unique_letters" =~ "$char" ]]; then
            unique_letters="${unique_letters}${char}"
        fi
    done

    local n_unique=${#unique_letters}
    local L=$(( min_len > n_unique ? min_len : n_unique ))

    if [ $L -gt $max_len ]; then
        max_len=$L
    fi

    local total_length=$(( RANDOM % (max_len - L + 1) + L ))
    local add_total=$(( total_length - n_unique ))

    local counts=()
    for ((i=0; i<n_unique; i++)); do
        counts[$i]=1
    done

    for ((i=0; i<add_total; i++)); do
        idx=$(( RANDOM % n_unique ))
        counts[$idx]=$(( counts[idx] + 1 ))
    done

    local result=""
    for ((i=0; i<n_unique; i++)); do
        local letter="${unique_letters:$i:1}"
        for ((j=0; j<${counts[$i]}; j++)); do
            result="${result}${letter}"
        done
    done

    echo "$result"
}

generate_folder_name() {
    local folder_name_part=$(generate_string "$folder_letters" 4 10)
    echo "${folder_name_part}_${current_date}"
}

generate_file_name() {
    local file_name_part=$(generate_string "$name_part" 4 10)
    local file_ext_part=$(generate_string "$ext_part" 1 3)
    echo "${file_name_part}_${current_date}.${file_ext_part}"
}
