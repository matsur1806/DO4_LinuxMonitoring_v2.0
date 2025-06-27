#!/bin/bash

set -e

source config.sh
source validations.sh
source generators.sh
source filesystem.sh
source logging.sh

main() {
    start_timer
    init_parameters "$@"
    validate_parameters
    create_chaos
    end_timer
    show_duration
}

main "$@"
