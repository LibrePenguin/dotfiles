#!/usr/bin/env bash

chosen=$(
  printf '%s\n' \
    ' [Cancel]' \
    ' Logout' \
    ' Shutdown' \
    ' Reboot' \
    ' Suspend' \
    ' Lock' |
    rofi -dmenu -hover-select -me-select-entry '' -me-accept-entry MousePrimary -i
)

case "$chosen" in
  ' Logout')
    swaymsg exit
    ;;
  ' Shutdown')
    systemctl poweroff
    ;;
  ' Reboot')
    systemctl reboot
    ;;
  ' Suspend')
    systemctl suspend
    ;;
  ' Lock')
    swaylock -f -i "$HOME/.config/sway/wallpapers/07.jpg"
    ;;
  *)
    # Cancel eller stängd meny: gör ingenting
    ;;
esac
