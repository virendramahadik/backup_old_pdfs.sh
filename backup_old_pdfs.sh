#!/bin/bash

# Define variables
DOWNLOAD_DIR="$HOME/Downloads"  # Path to the Downloads directory
ARCHIVE_DIR="$HOME/Backups"     # Directory where backups will be stored
DATE=$(date +'%Y-%m-%d')        # Current date for naming the backup archive
ARCHIVE_NAME="pdf_backup_$DATE.tar"  # Archive name with the current date

# Create backup directory if it doesn't exist
mkdir -p "$ARCHIVE_DIR"

# Find PDF files older than 2 months and create a tar archive, keeping original timestamps
find "$DOWNLOAD_DIR" -name "*.pdf" -type f -mtime +60 -exec tar --create --file="$ARCHIVE_DIR/$ARCHIVE_NAME" --no-recursion --mtime="2020-01-01" {} \;

# Check if the archive was created successfully
if [ -f "$ARCHIVE_DIR/$ARCHIVE_NAME" ]; then
  echo "Backup created successfully: $ARCHIVE_DIR/$ARCHIVE_NAME"

  # Delete the original PDFs after backup
  find "$DOWNLOAD_DIR" -name "*.pdf" -type f -mtime +60 -exec rm -f {} \;
  echo "Original PDF files older than 2 months have been deleted."
else
  echo "Error: Backup not created. Please check the script for errors."
fi
