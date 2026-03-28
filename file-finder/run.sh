#!/bin/bash
# file-finder: Find files matching a name pattern in a directory
# Arguments: PATTERN [DIRECTORY] (1 required, 1 optional; max 2 args)
# Usage: bash run.sh <PATTERN> [DIRECTORY]
# Output: List of matching file paths, bounded to 50 results

set -euo pipefail

if [ $# -lt 1 ] || [ $# -gt 2 ]; then
  echo "ERROR: Expected 1-2 arguments: <PATTERN> [DIRECTORY]"
  echo "Usage: bash run.sh <PATTERN> [DIRECTORY]"
  exit 1
fi

PATTERN="$1"
DIR_PATH="${2:-.}"

if [ ! -d "$DIR_PATH" ]; then
  echo "ERROR: Directory not found: $DIR_PATH"
  exit 1
fi

echo "PATTERN: $PATTERN"
echo "DIRECTORY: $DIR_PATH"
echo "---"

RESULTS=$(find "$DIR_PATH" -name "$PATTERN" -type f 2>/dev/null | sort | head -50) || true

if [ -z "$RESULTS" ]; then
  echo "FOUND: 0"
  echo "STATUS: OK"
  exit 0
fi

FILE_COUNT=$(echo "$RESULTS" | wc -l)
echo "$RESULTS"
echo "---"
echo "FOUND: $FILE_COUNT"
echo "STATUS: OK"
