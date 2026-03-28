#!/bin/bash
# text-search: Search for a text pattern in files within a directory
# Arguments: PATTERN [DIRECTORY] (1 required, 1 optional; max 2 args)
# Usage: bash run.sh <PATTERN> [DIRECTORY]
# Output: Matching lines with file:line format, bounded to 50 results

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

RESULTS=$(grep -rn --include='*' "$PATTERN" "$DIR_PATH" 2>/dev/null | head -50) || true

if [ -z "$RESULTS" ]; then
  echo "MATCHES: 0"
  echo "STATUS: OK"
  exit 0
fi

MATCH_COUNT=$(echo "$RESULTS" | wc -l)
echo "$RESULTS"
echo "---"
echo "MATCHES: $MATCH_COUNT"
echo "STATUS: OK"
