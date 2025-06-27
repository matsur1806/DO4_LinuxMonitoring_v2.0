#!/bin/bash

LOG_FILE="script.log"
current_date=$(date +"%d%m%y")

init_parameters() {
    abs_path="$1"
    num_folders="$2"
    folder_letters="$3"
    num_files="$4"
    file_letters="$5"
    file_size_str="$6"
    
    name_part="${file_letters%.*}"
    ext_part="${file_letters#*.}"
    
    if [[ "$file_size_str" =~ ^([0-9]+)kb$ ]]; then
        file_size_kb="${BASH_REMATCH[1]}"
    fi
}
