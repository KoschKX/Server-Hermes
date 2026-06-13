#!/bin/bash

# agent_backup.sh - Backup specific agent files to a zip archive

BACKUP_DIR="/Volumes/AI/Hermes/_BACKUP"
AGENT_HOME="/Volumes/AI/Hermes/hermes_home"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
FILENAME="agent-$TIMESTAMP.zip"

# Ensure backup directory exists
mkdir -p "$BACKUP_DIR"

echo "Starting agent backup..."

# Create a temporary directory for staging files
TMP_DIR=$(mktemp -d)

# Copy required files/folders to staging
echo "Collecting files..."
cp "$AGENT_HOME/config.yaml" "$TMP_DIR/" 2>/dev/null
cp "$AGENT_HOME/SOUL.md" "$TMP_DIR/" 2>/dev/null
cp -r "$AGENT_HOME/memories" "$TMP_DIR/" 2>/dev/null
cp -r "$AGENT_HOME/skills" "$TMP_DIR/" 2>/dev/null

# Zip the staged files
echo "Creating zip archive: $FILENAME"
(cd "$TMP_DIR" && zip -r "$BACKUP_DIR/$FILENAME" .)

# Clean up temporary directory
rm -rf "$TMP_DIR"

echo "Backup completed successfully: $BACKUP_DIR/$FILENAME"
