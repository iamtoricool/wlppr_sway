#!/usr/bin/env bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WALLPAPER_DIR="$HOME/Pictures/Wallpapers"
INDEX_FILE="${SCRIPT_DIR}/wlppr.index"
WALLPAPER_CONF="${SCRIPT_DIR}/wlppr.conf"

FILL_MODE="panscan=1.0"
BG_COLOR="#000000"

mkdir -p "$WALLPAPER_DIR"

mapfile -t IMAGES < <(find "$WALLPAPER_DIR" -maxdepth 1 -type f \( \
    -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.jxl" -o \
    -iname "*.gif" -o -iname "*.webp" -o -iname "*.bmp" -o -iname "*.pnm" -o \
    -iname "*.tiff" -o -iname "*.avif" -o -iname "*.mp4" -o -iname "*.webm" \
    \) | sort)

if [ ${#IMAGES[@]} -eq 0 ]; then
    echo "No wallpapers found in $WALLPAPER_DIR"
    echo "Add images or videos to this directory and try again."
    exit 1
fi

if [ ! -f "$INDEX_FILE" ]; then
    echo "0" > "$INDEX_FILE"
fi

CURRENT_INDEX=$(cat "$INDEX_FILE")
TOTAL=${#IMAGES[@]}

case "$1" in
    next)
        NEW_INDEX=$(( (CURRENT_INDEX + 1) % TOTAL ))
        ;;
    prev)
        NEW_INDEX=$(( (CURRENT_INDEX - 1 + TOTAL) % TOTAL ))
        ;;
    *)
        echo "Usage: $0 {next|prev}"
        exit 1
        ;;
esac

echo "$NEW_INDEX" > "$INDEX_FILE"

NEW_WALLPAPER="${IMAGES[NEW_INDEX]}"

pkill -f "mpvpaper.*wlppr" 2>/dev/null || true
sleep 0.2

mpvpaper -f -o "no-audio loop ${FILL_MODE} --background-color='${BG_COLOR}'" ALL "$NEW_WALLPAPER" 2>/dev/null &

echo "mpvpaper -f -o \"no-audio loop ${FILL_MODE} --background-color='${BG_COLOR}'\" ALL \"$NEW_WALLPAPER\"" > "$WALLPAPER_CONF"

echo "Wallpaper changed to: $NEW_WALLPAPER"
echo "(Persistent across config reloads)"