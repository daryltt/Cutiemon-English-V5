#!/usr/bin/env bash
# apply_patch.sh – Apply an xdelta3 patch to a base file.
#
# Usage:
#   bash apply_patch.sh <base_file> <patch_file> <output_file>

set -euo pipefail

if [ "$#" -ne 3 ]; then
  echo "Usage: $0 <base_file> <patch_file> <output_file>"
  exit 1
fi

BASE="$1"
PATCH="$2"
OUTPUT="$3"

if ! command -v xdelta3 &>/dev/null; then
  echo "Error: xdelta3 is not installed. Install it and try again."
  exit 1
fi

echo "Applying patch: $PATCH -> $OUTPUT"
xdelta3 -d -s "$BASE" "$PATCH" "$OUTPUT"
echo "Patched file created successfully: $OUTPUT"
