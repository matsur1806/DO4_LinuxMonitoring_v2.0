#!/bin/bash

generate_name() {
    local chars=$1
    local min_len=$2
    local max_len=$3
    
    local unique_chars=""
    for ((i=0; i<${#chars}; i++)); do
        char="${chars:$i:1}"
        [[ ! "$unique_chars" =~ "$char" ]] && unique_chars+="$char"
    done

    local len=$(( RANDOM % (max_len - min_len + 1) + min_len ))
    local result=""
    
    for ((i=0; i<${#unique_chars}; i++)); do
        result+="${unique_chars:$i:1}"
    done

    while [ ${#result} -lt $len ]; do
        random_char="${chars:$(( RANDOM % ${#chars} )):1}"
        result+="$random_char"
    done

    echo "$result" | fold -w1 | shuf | tr -d '\n'
    echo
}

generate_folder_name() {
    local name=$(generate_name "$folder_chars" $MIN_NAME_LEN 10)
    echo "${name}_${current_date}"
}

generate_file_name() {
    local name=$(generate_name "$name_part" $MIN_NAME_LEN 10)
    local ext=$(generate_name "$ext_part" 1 3)
    echo "${name}_${current_date}.${ext}"
}
