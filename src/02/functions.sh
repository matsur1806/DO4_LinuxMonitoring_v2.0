#!/bin/bash

validate_input() {
    if [[ $# -ne 3 ]]; then
        echo "Неверное количество параметров. Необходимо 3 параметра:"
        exit 1
    fi

    if [[ ! $1 =~ ^[a-zA-Z]{1,7}$ ]]; then
        echo "Параметр 1 неверный. Должен содержать только буквы (1-7 символов).\n\
        Получено: '$1'"
        exit 1
    fi

    if [[ ! $2 =~ ^[a-zA-Z]{1,7}\.[a-zA-Z]{1,3}$ ]]; then
        echo "Параметр 2 неверный. Должен быть в формате: 'name.ext' (1-7 букв.имя, 1-3 букв.расширение).\n\
        Получено: '$2'"
        exit 1
    fi

    if [[ ! $3 =~ ^[0-9]+Mb$ ]] || [[ ${3%Mb} -gt 100 ]]; then
        echo "Параметр 3 неверный. Должен быть в формате 'XMb' (1-100).\n\
        Получено: '$3'"
    fi
}

init_variables() {
    CURRENT_DATE=$(date +"%d%m%y")
    
    FOLDER_CHARS=$1
    FILE_CHARS=${2%.*}
    FILE_EXT=${2#*.}
    FILE_SIZE=${3%Mb}
    
    START_TIME=$(date +"%Y-%m-%d %H:%M:%S")
    START_SECONDS=$(date +%s)
}

generate_name() {
    local chars=$1
    local min_length=$2
    local length=$(( RANDOM % (7 - min_length + 1) + min_length ))
    local name=""
    
    for (( i=0; i<${#chars}; i++ )); do
        name+=${chars:$i:1}
    done
    
    while [[ ${#name} -lt $length ]]; do
        random_char=${chars:$(( RANDOM % ${#chars} )):1}
        name+=$random_char
    done
    
    echo "${name}_$CURRENT_DATE"
}

create_folders_and_files() {
    echo "Starting folder creation at $(date)" > "$LOG_FILE"
    
    while [[ $(df -m / | awk 'NR==2 {print $4}') -gt $MIN_FREE_SPACE ]]; do
        folder_name=$(generate_name "$FOLDER_CHARS" "$MIN_NAME_LENGTH")
        folder_path=$(find / -type d -not -path '*/bin/*' -not -path '*/sbin/*' 2>/dev/null | shuf -n 1)/$folder_name
        
        mkdir -p "$folder_path" 2>/dev/null
        if [[ $? -ne 0 ]]; then
            continue
        fi
        
        echo "$folder_path $(date +"%Y-%m-%d %H:%M:%S")" >> "$LOG_FILE"
        
        file_count=$(( RANDOM % 10 + 1 ))
        for (( i=0; i<file_count; i++ )); do
            file_name=$(generate_name "$FILE_CHARS" "$MIN_NAME_LENGTH").$FILE_EXT
            file_path="$folder_path/$file_name"
            
            dd if=/dev/zero of="$file_path" bs=1M count=$FILE_SIZE 2>/dev/null
            
            echo "$file_path $(date +"%Y-%m-%d %H:%M:%S") ${FILE_SIZE}Mb" >> "$LOG_FILE"
            
            if [[ $(df -m / | awk 'NR==2 {print $4}') -le $MIN_FREE_SPACE ]]; then
                break 2
            fi
        done
        
        if [[ $(grep -c " $(date +"%Y-%m-%d")" "$LOG_FILE") -ge $MAX_FOLDERS ]]; then
            break
        fi
    done
}

finalize() {
    END_TIME=$(date +"%Y-%m-%d %H:%M:%S")
    END_SECONDS=$(date +%s)
    TOTAL_TIME=$(( END_SECONDS - START_SECONDS ))
    
    echo "Script started at: $START_TIME" >> "$LOG_FILE"
    echo "Script finished at: $END_TIME" >> "$LOG_FILE"
    echo "Total execution time: $TOTAL_TIME seconds" >> "$LOG_FILE"
    
    echo "Script execution completed."
    echo "Start time: $START_TIME"
    echo "End time: $END_TIME"
    echo "Total execution time: $TOTAL_TIME seconds"
}