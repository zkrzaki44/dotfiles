#!/bin/bash
chosen=$(cat ~/.config/rofi/emojis | rofi -dmenu -p "󰱨  Emoji" -i | awk '{print $1}')
[ -z "$chosen" ] && exit
echo -n "$chosen" | wl-copy
