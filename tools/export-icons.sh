#!/bin/bash
# Regenerates data/icons/ from branding/logo-tile-small.svg (needs ImageMagick with librsvg).
# Every size, and the scalable SVG, uses the same tile with the book.
set -euo pipefail
cd "$(dirname "$0")/.."
ID=io.github.altay301.Nezuyomi
OUT=data/icons/hicolor
SRC=branding/logo-tile-small.svg
for size in 16 22 24 32 48 64 128 256 512; do
    mkdir -p "$OUT/${size}x${size}/apps"
    magick -background none -density 768 "$SRC" -resize "${size}x${size}" "PNG32:$OUT/${size}x${size}/apps/$ID.png"
done
mkdir -p "$OUT/scalable/apps"
cp "$SRC" "$OUT/scalable/apps/$ID.svg"
echo "icons written to $OUT from $SRC"
