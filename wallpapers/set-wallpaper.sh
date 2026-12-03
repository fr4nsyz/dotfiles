#!/usr/bin/env bash
# Set the desktop picture for every Space.
# Usage: set-wallpaper.sh [name-or-absolute-path]
# Defaults to $WALLPAPER, then starry-sky.png inside $WALLPAPER_DIR.
set -euo pipefail

WALLPAPER_DIR="${WALLPAPER_DIR:-$HOME/wallpapers}"
target="${1:-${WALLPAPER:-starry-sky.png}}"

case "$target" in
  /*) ;;
  *) target="$WALLPAPER_DIR/$target" ;;
esac

if [ ! -f "$target" ]; then
  echo "wallpaper not found: $target" >&2
  exit 1
fi

/usr/bin/osascript -e 'tell application "System Events" to set picture of every desktop to "'"$target"'"'
printf '%s\n' "$target"
