#!/bin/bash
# slug-generator: Generate a URL-friendly slug from text
# Arguments: TEXT (required), SEPARATOR (optional: - or _, default: -)
# Usage: bash run.sh <TEXT> [SEPARATOR]
# Output: Clean slug with status indicator

set -euo pipefail

if [ $# -lt 1 ] || [ $# -gt 2 ]; then
  echo "ERROR: Expected 1-2 arguments: <TEXT> [SEPARATOR]"
  echo "Usage: bash run.sh <TEXT> [-|_]"
  exit 1
fi

TEXT="$1"
SEP="${2:--}"

if [ -z "$TEXT" ]; then
  echo "ERROR: TEXT must not be empty"
  exit 1
fi

case "$SEP" in
  -|_) ;;
  *)
    echo "ERROR: SEPARATOR must be '-' or '_', got: $SEP"
    exit 1
    ;;
esac

# Generate slug: lowercase, replace non-alphanumeric with separator, collapse multiples, trim edges
SLUG=$(printf '%s' "$TEXT" | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9]/'$SEP'/g' | sed 's/'"$SEP$SEP"'*/'"$SEP"'/g' | sed 's/^'"$SEP"'//' | sed 's/'"$SEP"'$//')

echo "INPUT: $TEXT"
echo "SEPARATOR: $SEP"
echo "SLUG: $SLUG"
echo "STATUS: OK"
