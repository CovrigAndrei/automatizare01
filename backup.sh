#!/bin/bash

# Check if at least one argument (source directory) is provided
if [ $# -lt 1 ]; then
    echo "Error: Please provide the source directory path."
    echo "Usage: $0 <source_directory> [backup_directory]"
    exit 1
fi

# Assign arguments to variables
SOURCE_DIR="$1"
BACKUP_DIR="${2:-/backup}" # Default to /backup if second argument is not provided

# Get current date for the backup filename
CURRENT_DATE=$(date +%Y-%m-%d)

# Define the backup filename with date
BACKUP_FILE="$BACKUP_DIR/backup_$CURRENT_DATE.tar.gz"

# Check if source directory exists
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Source directory '$SOURCE_DIR' does not exist."
    exit 1
fi

# Check if backup directory exists, create it if it doesn't
if [ ! -d "$BACKUP_DIR" ]; then
    echo "Backup directory '$BACKUP_DIR' does not exist. Creating it..."
    mkdir -p "$BACKUP_DIR"
    if [ $? -ne 0 ]; then
        echo "Error: Failed to create backup directory '$BACKUP_DIR'."
        exit 1
    fi
fi

# Create the tar.gz archive
tar -czf "$BACKUP_FILE" -C "$SOURCE_DIR" .
if [ $? -eq 0 ]; then
    echo "Backup successfully created at: $BACKUP_FILE"
else
    echo "Error: Failed to create backup."
    exit 1
fi

exit 0