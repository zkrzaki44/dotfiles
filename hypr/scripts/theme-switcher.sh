#!/bin/bash
chosen=$(printf "🖼️ Wallpaper Colors\n🌙 Catppuccin Mocha\n🎨 Monokai Pro" | rofi -dmenu -p "  Waybar Theme")

case "$chosen" in
    "🖼️ Wallpaper Colors")
        ~/.config/hypr/scripts/apply-colors.sh
        ;;
    "🌙 Catppuccin Mocha")
        cat > ~/.config/waybar/colors.css << EOF
@define-color foreground #cdd6f4;
@define-color background #1e1e2e;
@define-color color0 #1e1e2e;
@define-color color1 #f38ba8;
@define-color color2 #a6e3a1;
@define-color color3 #f9e2af;
@define-color color4 #89b4fa;
@define-color color5 #cba6f7;
@define-color color6 #89dceb;
@define-color color7 #cdd6f4;
@define-color color15 #cdd6f4;
EOF
        killall -q waybar; sleep 0.5; waybar > /dev/null 2>&1 &
        ;;
    "🎨 Monokai Pro")
        cat > ~/.config/waybar/colors.css << EOF
@define-color foreground #fcfcfa;
@define-color background #2d2a2e;
@define-color color0 #2d2a2e;
@define-color color1 #ff6188;
@define-color color2 #a9dc76;
@define-color color3 #ffd866;
@define-color color4 #78dce8;
@define-color color5 #ab9df2;
@define-color color6 #78dce8;
@define-color color7 #fcfcfa;
@define-color color15 #fcfcfa;
EOF
        killall -q waybar; sleep 0.5; waybar > /dev/null 2>&1 &
        ;;
esac
