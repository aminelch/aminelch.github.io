#!/bin/bash
set -e

if [ -z "$1" ]; then
  echo "Usage: $0 <path-to-image-or-post-dir>"
  echo "Example: $0 content/posts/recap-2026/feature.jpg"
  exit 1
fi

INPUT="$1"
if [ -d "$INPUT" ]; then
  FOUND=""
  for name in feature cover; do
    for ext in jpg jpeg png webp; do
      if [ -f "$INPUT/$name.$ext" ]; then
        FOUND="$INPUT/$name.$ext"
        break 2
      fi
    done
  done
  if [ -z "$FOUND" ]; then
    echo "Error: no feature.* or cover.* found in '$INPUT'."
    exit 1
  fi
  INPUT="$FOUND"
fi

if [ ! -f "$INPUT" ]; then
  echo "Error: '$INPUT' not found."
  exit 1
fi

if ! command -v convert >/dev/null 2>&1; then
  echo "Error: ImageMagick 'convert' is not installed."
  exit 1
fi

DIR=$(dirname "$INPUT")
OUTPUT="$DIR/thumb.jpg"

convert "$INPUT" -resize 600x400 -quality 85 "$OUTPUT"
echo "Created $OUTPUT (600x400, quality 85)"
