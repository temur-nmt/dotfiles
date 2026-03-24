#!/usr/bin/env bash

chosen=$(printf " Shutdown\n Reboot\n Suspend\n Hibernate\n Logout" | rofi -dmenu -i -p "Power")

case "$chosen" in
    " Shutdown") systemctl poweroff ;;
    " Reboot") systemctl reboot ;;
    " Suspend") systemctl suspend ;;
    " Hibernate") systemctl hibernate ;;
    " Logout") hyprctl dispatch exit ;;
esac
