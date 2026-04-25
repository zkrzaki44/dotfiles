#!/bin/bash
WALLPAPER=$(grep "^wallpaper " ~/.config/waypaper/config.ini | cut -d= -f2 | tr -d ' ' | sed "s|~|$HOME|g")
wal -i "$WALLPAPER" -n -q
WALLPAPER_REAL=$(echo $WALLPAPER | sed "s|~|$HOME|g")
sed -i "s|^image=.*|image=$WALLPAPER_REAL|" ~/.config/swaylock/config
COLOR1=$(cat ~/.cache/wal/colors | sed -n '5p' | tr -d '\n')
COLOR2=$(cat ~/.cache/wal/colors | sed -n '3p' | tr -d '\n')
sed -i "s|col.active_border = .*|col.active_border = rgba(${COLOR1:1}ee) rgba(${COLOR2:1}ee) 45deg|" ~/.config/hypr/hyprland.conf
cp ~/.cache/wal/colors-waybar.css ~/.config/waybar/colors.css
kitty @ --to unix:/tmp/kitty set-colors --all --configured ~/.cache/wal/colors-kitty.conf 2>/dev/null
killall -q waybar
sleep 0.5
waybar > /dev/null 2>&1 &
hyprctl reload
