#!/bin/bash
# file-backup: Create a timestamped backup copy of a file
# Arguments: FILE_PATH [BACKUP_DIR] (1 required, 1 optional; max 2 args)
# Usage: bash run.sh <FILE_PATH> [BACKUP_DIR]
# Output: Deterministic success/failure with backup file path

set -euo pipefail

if [ $# -lt 1 ] || [ $# -gt 2 ]; then
  echo "ERROR: Expected 1-2 arguments: <FILE_PATH> [BACKUP_DIR]"
  echo "Usage: bash run.sh <FILE_PATH> [BACKUP_DIR]"
  exit 1
fi

FILE_PATH="$1"
BACKUP_DIR="${2:-$(dirname "$FILE_PATH")}"

if [ ! -f "$FILE_PATH" ]; then
  echo "ERROR: File not found: $FILE_PATH"
  exit 1
fi

if [ ! -d "$BACKUP_DIR" ]; then
  echo "ERROR: Backup directory not found: $BACKUP_DIR"
  exit 1
fi

BASENAME=$(basename "$FILE_PATH")
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
BACKUP_FILE="$BACKUP_DIR/${BASENAME}.backup_${TIMESTAMP}"

cp "$FILE_PATH" "$BACKUP_FILE"

ORIGINAL_SIZE=$(wc -c < "$FILE_PATH")
BACKUP_SIZE=$(wc -c < "$BACKUP_FILE")

echo "SOURCE: $FILE_PATH"
echo "BACKUP: $BACKUP_FILE"
echo "SIZE: $ORIGINAL_SIZE bytes"
echo "VERIFIED: $([ "$ORIGINAL_SIZE" -eq "$BACKUP_SIZE" ] && echo "YES" || echo "NO")"
echo "STATUS: OK"
