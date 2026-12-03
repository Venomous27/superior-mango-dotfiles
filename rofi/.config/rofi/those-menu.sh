#!/bin/bash

OPT=$(printf " Shutdown\n󰒲 Sleep\n󰍃 Logout\n Lock\n Reboot\n󰌢 Laptop Screen Only\n󰍹 External Monitor Only\n󱟱 Both On\n󰌪 Power-save mode\n󰗑 Balanced mode\n󱓞 Performance mode"\
  | rofi -dmenu -i -matching fuzzy -p 'Those Menus' -theme ~/.config/rofi/those-menu.rasi)


DISPLAYCONF=$HOME/.config/mango/monitors.conf

case $OPT in
" Shutdown")
  systemctl poweroff
  ;;
"󰒲 Sleep")
  systemctl suspend
  ;;
"󰍃 Logout")
  loginctl terminate-user $USER
  ;;
" Reboot")
  systemctl reboot
  ;;
" Lock")
  swaylock
  ;;
"󰌢 Laptop Screen Only")
  echo 'monitor_rule=name:HDMI-A-1,width:1920,height:1080,refresh:143.996994,x:2000,y:0,rr:0,disable:1
monitor_rule=name:eDP-1,width:1920,height:1080,refresh:120.212997,x:0,y:0,rr:0,disable:0' >$DISPLAYCONF
  mmsg dispatch wakeup_monitor,eDP-1
  mmsg dispatch sleep_monitor,HDMI-A-1
  mmsg dispatch reload_config
  notify-send "display set to laptop-only"
  ;;
"󰍹 External Monitor Only")
  echo 'monitor_rule=name:HDMI-A-1,width:1920,height:1080,refresh:143.996994,x:2000,y:0,rr:0,disable:0
monitor_rule=name:eDP-1,width:1920,height:1080,refresh:120.212997,x:0,y:0,rr:0,disable:1' >$DISPLAYCONF
  mmsg dispatch wakeup_monitor,HDMI-A-1
  mmsg dispatch sleep_monitor,eDP-1
  mmsg dispatch reload_config
  notify-send "display set to External-only"
  ;;
"󱟱 Both On")
  echo 'monitor_rule=name:HDMI-A-1,width:1920,height:1080,refresh:143.996994,x:2000,y:0,rr:0,disable:0
monitor_rule=name:eDP-1,width:1920,height:1080,refresh:120.212997,x:0,y:0,rr:0,disable:0' >$DISPLAYCONF
  mmsg dispatch wakeup_monitor,HDMI-A-1
  mmsg dispatch wakeup_monitor,eDP-1
  mmsg dispatch reload_config
  notify-send "display set to Both Screen On"
  ;;
"󰌪 Power-save mode")
  powerprofilesctl set power-saver
  ;;
"󰗑 Balanced mode")
  powerprofilesctl set balanced
  ;;
"󱓞 Performance mode") 
  powerprofilesctl set performance
  ;;
 esac
