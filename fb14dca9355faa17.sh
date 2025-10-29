#!/bin/bash

# Script to create a backup of a file
# Usage: ./backup_script.sh <source_file> [backup_name]

create_backup() {
    local source_file="$1"
    local backup_name="$2"
    
    # Check if source file is provided
    if [[ -z "$source_file" ]]; then
        echo "Error: No source file specified."
        echo "Usage: $0 <source_file> [backup_name]"
        exit 1
    fi
    
    # Check if source file exists
    if [[ ! -f "$source_file" ]]; then
        echo "Error: Source file '$source_file' does not exist."
        exit 1
    fi
    
    # If no backup name provided, generate one
    if [[ -z "$backup_name" ]]; then
        # Generate a random backup name using timestamp and random string
        local timestamp=$(date +%Y%m%d_%H%M%S)
        local random_suffix=$(openssl rand -hex 4)
        backup_name="${source_file}.backup_${timestamp}_${random_suffix}"
    fi
    
    # Create the backup
    cp "$source_file" "$backup_name"
    
    if [[ $? -eq 0 ]]; then
        echo "Backup created successfully: $backup_name"
    else
        echo "Error: Failed to create backup."
        exit 1
    fi
}

# Call the function with all provided arguments
create_backup "$1" "$2"