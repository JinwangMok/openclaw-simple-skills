#!/bin/bash
# disk-usage: Show disk space usage of a directory
# Arguments: [DIRECTORY] (optional, defaults to current directory)
# Usage: bash run.sh [DIRECTORY]
# Output: Sorted list of items by size, then total, deterministic format

set -euo pipefail

if [ $# -gt 1 ]; then
  echo "ERROR: Expected at most 1 argument: [DIRECTORY]"
  echo "Usage: bash run.sh [DIRECTORY]"
  exit 1
fi

DIR_PATH="${1:-.}"

if [ ! -d "$DIR_PATH" ]; then
  echo "ERROR: Directory not found: $DIR_PATH"
  exit 1
fi

echo "DIRECTORY: $DIR_PATH"
echo "---"
ITEM_COUNT=0
while IFS= read -r line; do
  echo "ITEM: $line"
  ITEM_COUNT=$((ITEM_COUNT + 1))
done < <(du -sh "$DIR_PATH"/* 2>/dev/null | sort -rh | head -20)
echo "ITEMS_SHOWN: $ITEM_COUNT"
echo "---"
TOTAL=$(du -sh "$DIR_PATH" 2>/dev/null | cut -f1)
echo "TOTAL: $TOTAL"
echo "STATUS: OK"
