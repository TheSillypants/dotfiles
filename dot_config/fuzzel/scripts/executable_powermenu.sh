#!/bin/bash

SELECTION="$(printf "1 - Lock\0icon\x1fsystem-lock-screen-symbolic\n2 - Suspend\0icon\x1fmedia-playback-pause-symbolic\n3 - Log out\0icon\x1fsystem-log-out-symbolic\n4 - Reboot\0icon\x1fsystem-reboot-symbolic\n5 - Shutdown\0icon\x1fsystem-shutdown-symbolic" | fuzzel --prompt-color "#eba0acff" --selection-text-color "#eba0acff" --selection-color "#585b92ff" --icon-theme Adwaita --dmenu -l 5 -p "Power Menu: ")"

case $SELECTION in
	*"Lock")
		loginctl lock-session;;
	*"Suspend")
		loginctl suspend;;
	*"Log out")
		niri msg action quit --skip-confirmation;;
	*"Reboot")
		loginctl reboot;;
	*"Shutdown")
		loginctl poweroff;;
esac
