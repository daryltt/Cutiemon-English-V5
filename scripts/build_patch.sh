#!/usr/bin/env bash
# build_patch.sh – Generate an xdelta3 patch from original and translated files.
#
# Usage:
#   bash build_patch.sh <original_file> <translated_file> <output_patch>

set -euo pipefail

if [ "$#" -ne 3 ]; then
  echo "Usage: $0 <original_file> <translated_file> <output_patch>"
  exit 1
fi

ORIGINAL="$1"
TRANSLATED="$2"
OUTPUT="$3"

if ! command -v xdelta3 &>/dev/null; then
  echo "Error: xdelta3 is not installed. Install it and try again."
  exit 1
fi

echo "Building patch: $OUTPUT"
xdelta3 -e -s "$ORIGINAL" "$TRANSLATED" "$OUTPUT"
echo "Patch created successfully: $OUTPUT"
