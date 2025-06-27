#!/bin/bash

start_timer() {
    start_time=$(date +%s)
    echo "=== REVENGE STARTED ===" > "$LOG_FILE"
    log_message "Start time: $(date '+%Y-%m-%d %H:%M:%S')"
}

end_timer() {
    end_time=$(date +%s)
    log_message "End time: $(date '+%Y-%m-%d %H:%M:%S')"
}

log_message() {
    echo "$1" >> "$LOG_FILE"
}

show_duration() {
    local duration=$((end_time - start_time))
    local message="Operation duration: $duration seconds"
    echo "$message"
    log_message "$message"
    echo "=== REVENGE COMPLETE ===" >> "$LOG_FILE"
}
