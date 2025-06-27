#!/bin/bash

folder_chars=""
file_chars=""
file_size_mb=0
name_part=""
ext_part=""

MAX_FOLDERS=100
MIN_FILES=1
MAX_FILES=10
MIN_NAME_LEN=5
LOG_FILE="sandwich_revenge.log"
current_date=$(date +"%d%m%y")
start_time=""
end_time=""

init_parameters() {
    folder_chars="$1"
    file_chars="$2"
    file_size_mb="${3/Mb/}" 
    
    IFS='.' read -r name_part ext_part <<< "$file_chars"
}
