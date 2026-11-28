#!/usr/bin/env bash
set -euo pipefail

# temp file for the screenshot
TMP="$(mktemp --suffix=.png)"
trap 'rm -f "$TMP"' EXIT

# Make sure slurp and grim exist
for cmd in slurp grim tesseract wl-copy notify-send; do
  command -v $cmd >/dev/null 2>&1 || {
    echo "$cmd not found; install it"
    exit 1
  }
done

# select area
GEOM="$(slurp)"
if [ -z "$GEOM" ]; then
  notify-send "OCR" "Selection cancelled"
  exit 1
fi

# capture to tmp file
grim -g "$GEOM" "$TMP" || {
  notify-send "OCR" "Capture failed"
  exit 1
}

# OCR with English + Arabic
TXT="$(tesseract "$TMP" stdout -l eng+ara --dpi 300 2>/dev/null || true)"
TXT="$(printf '%s' "$TXT" | sed '/^\s*$/d')"

if [ -z "$TXT" ]; then
  notify-send "OCR" "No text found"
  exit 0
fi

# copy to clipboard (wl-copy), and notify
printf '%s' "$TXT" | wl-copy
# optional: copy a short preview in notification
notify-send "OCR" "Copied text to clipboard"
