#!/bin/bash
# json-formatter: Pretty-print a JSON file with optional indent level
# Arguments: FILE_PATH (required), INDENT (optional, default 2)
# Usage: bash run.sh <FILE_PATH> [INDENT]
# Output: Formatted JSON with status indicator

set -euo pipefail

if [ $# -lt 1 ] || [ $# -gt 2 ]; then
  echo "ERROR: Expected 1-2 arguments: <FILE_PATH> [INDENT]"
  echo "Usage: bash run.sh <FILE_PATH> [INDENT]"
  exit 1
fi

FILE_PATH="$1"
INDENT="${2:-2}"

if [ ! -f "$FILE_PATH" ]; then
  echo "ERROR: File not found: $FILE_PATH"
  exit 1
fi

if ! echo "$INDENT" | grep -qE '^[0-9]+$'; then
  echo "ERROR: INDENT must be a positive integer, got: $INDENT"
  exit 1
fi

echo "FILE: $FILE_PATH"
echo "INDENT: $INDENT"
echo "---"

if ! OUTPUT=$(python3 -m json.tool --indent "$INDENT" "$FILE_PATH" 2>&1); then
  echo "ERROR: Invalid JSON - $OUTPUT"
  exit 1
fi

echo "$OUTPUT"
echo "---"
LINES=$(echo "$OUTPUT" | wc -l)
echo "OUTPUT_LINES: $LINES"
echo "STATUS: OK"
