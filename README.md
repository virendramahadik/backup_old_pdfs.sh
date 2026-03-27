# PDF Backup Script

This script finds and backs up old PDF files (older than 2 months) from the Downloads folder. It creates a `.tar` archive and deletes the original files to free up space.

## Features
- Backs up PDF files older than 2 months.
- Archives them into a `.tar` file with the current date.
- Deletes the original PDFs after successful backup.

## Usage

To run the script, simply execute the following command:

```bash
./backup_old_pdfs.sh
