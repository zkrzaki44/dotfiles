#!/bin/bash

WALLPAPER_DIR="$HOME/Pictures/Wallpapers"

selected=$(ls "$WALLPAPER_DIR" | rofi -dmenu -p "󰸉  Wallpaper" -i)

[ -z "$selected" ] && exit 0

swww img "$WALLPAPER_DIR/$selected" \
    --transition-type wipe \
    --transition-duration 1

wal -i "$WALLPAPER_DIR/$selected" -n -q

cat ~/.cache/wal/colors-waybar.css > ~/.config/waybar/colors.css 2>/dev/null
$HOME/.config/hypr/scripts/apply-colors.sh &
