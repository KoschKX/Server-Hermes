#!/bin/bash

# Hermes Backup Script
# Creates a timestamped zip backup of the Hermes folder

# Get the directory where the script is located
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
cd "$SCRIPT_DIR"

# Get current date and time
DATETIME=$(date +"%Y-%m-%d_%H-%M")

# Create backup directory if it doesn't exist
BACKUP_DIR="_BACKUP"
mkdir -p "$BACKUP_DIR"

# Set backup file name
BACKUP_NAME="Hermes-${DATETIME}.zip"
BACKUP_PATH="$BACKUP_DIR/$BACKUP_NAME"

echo "Creating backup: $BACKUP_NAME"
echo "Please wait..."

# Create temporary folder for backup outside of the backup directory
TEMP_BACKUP="temp_backup_tmp"
rm -rf "$TEMP_BACKUP"
mkdir -p "$TEMP_BACKUP"

# Copy all files except backup directory and this script
for file in *; do
    if [ "$file" != "backup.sh" ] && [ "$file" != "$BACKUP_DIR" ] && [ "$file" != "$TEMP_BACKUP" ]; then
        if [ -f "$file" ]; then
            cp "$file" "$TEMP_BACKUP/"
        fi
    fi
done

# Copy subdirectories except excluded folders
for dir in */; do
    dir=${dir%/}
    if [ "$dir" != "$BACKUP_DIR" ] && [ "$dir" != ".venv" ] && [ "$dir" != ".claude" ] && [ "$dir" != "data" ] && [ "$dir" != "$TEMP_BACKUP" ]; then
        cp -r "$dir" "$TEMP_BACKUP/"
    fi
done

# Create zip file from the contents of the temporary folder
cd "$TEMP_BACKUP"
zip -r "$SCRIPT_DIR/$BACKUP_PATH" .
cd "$SCRIPT_DIR"

# Clean up temporary folder
rm -rf "$TEMP_BACKUP"

echo ""
echo "Backup complete: $BACKUP_PATH"
echo ""
