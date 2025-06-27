#!/bin/bash

create_chaos() {
    local created_folders=0
    
    while [[ $created_folders -lt $MAX_FOLDERS ]]; do
        check_free_space
        
        local target_dir=$(find / -type d 2>/dev/null | grep -v -E '/(bin|sbin)/?' | shuf -n 1)
        [[ -z "$target_dir" ]] && continue
        
        local folder_name=$(generate_folder_name)
        local full_path="${target_dir}/${folder_name}"
        
        mkdir -p "$full_path" 2>/dev/null || continue
        log_message "CREATED FOLDER: $full_path $(date '+%Y-%m-%d %H:%M:%S')"
        
        create_files "$full_path"
        ((created_folders++))
    done
}

create_files() {
    local folder=$1
    local num_files=$(( RANDOM % (MAX_FILES - MIN_FILES + 1) + MIN_FILES ))
    
    for ((i=0; i<num_files; i++)); do
        check_free_space
        
        local file_name=$(generate_file_name)
        local file_path="${folder}/${file_name}"
        
        dd if=/dev/urandom of="$file_path" bs=1M count=$file_size_mb 2>/dev/null
        log_message "CREATED FILE: $file_path $(date '+%Y-%m-%d %H:%M:%S') ${file_size_mb}Mb"
    done
}
