#!/bin/bash

check_free_space() {
    local required_kb=$(( file_size_kb * num_files * num_folders ))
    local free_space_kb=$(df -k / | awk 'NR==2 {print $4}')
    
    if [ "$free_space_kb" -le 1048576 ]; then
        log_message "Прерывание: В файловой системе осталось 1 ГБ свободного места."
        exit 1
    fi
}

create_folder_structure() {
    for ((i=0; i<num_folders; i++)); do
        check_free_space
        
        folder_name=$(generate_folder_name)
        full_folder_path="${abs_path}/${folder_name}"
        
        sudo mkdir -p "$full_folder_path"
        log_message "$full_folder_path $(date +"%Y-%m-%d %H:%M:%S")"
        
        create_files_in_folder "$full_folder_path"
    done
}

create_files_in_folder() {
    local folder_path=$1
    
    for ((j=0; j<num_files; j++)); do
        check_free_space
        
        file_name=$(generate_file_name)
        full_file_path="${folder_path}/${file_name}"
        
        sudo dd if=/dev/zero of="$full_file_path" bs=1024 count="$file_size_kb" status=none
        log_message "$full_file_path $(date +"%Y-%m-%d %H:%M:%S") ${file_size_kb}Kb"
    done
}
