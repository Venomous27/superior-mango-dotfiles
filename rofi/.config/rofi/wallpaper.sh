#!/bin/bash

IMG=$(find ~/Pictures/Wallpapers/ -type f | sed "s|$HOME/Pictures/Wallpapers/||"\
  | rofi -dmenu -i -matching fuzzy -p 'Wallpaper' -theme ~/.config/rofi/wallpaper.rasi)

if [ "$IMG" == "" ]; then exit 1; fi

awww img ~/Pictures/Wallpapers/$IMG --transition-type fade --transition-duration 1

wal -i ~/Pictures/Wallpapers/$IMG

setsid wayle panel restart </dev/null >/dev/null 2>&1
