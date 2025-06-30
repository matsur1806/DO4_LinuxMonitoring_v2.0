#!/bin/bash

source config.sh
source functions.sh

validate_input $1 $2 $3
init_variables $1 $2 $3

create_folders_and_files

finalize