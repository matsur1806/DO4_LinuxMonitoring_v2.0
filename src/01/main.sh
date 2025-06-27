#!/bin/bash

set -e

source config.sh
source validations.sh
source generators.sh
source filesystem.sh
source logging.sh

main() {
    validate_parameters_count "$@"
    
    init_parameters "$@"
    
    validate_all_parameters
    
    create_folder_structure
    
    echo "Скрипт успешно завершен. Лог сохранен в $LOG_FILE"
}

main "$@"
