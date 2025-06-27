#!/bin/bash

init_logging() {
    echo "Лог скрипта запущен: $(date)" > "$LOG_FILE"
}

log_message() {
    echo "$1" >> "$LOG_FILE"
}
