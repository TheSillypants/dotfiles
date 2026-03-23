#!/bin/bash

SELECTION="$(printf "1 - Built-In Display On\n2 - Built-In Display Off\n3 - Dock Display On\n4 - Dock Display Off" | fuzzel --prompt-color "#eba0acff" --selection-text-color "eba0acff" --selection-color "585b92ff" --dmenu -l 4 -p "Display Management: ")"

case $SELECTION in 
	*"Built-In Display On")
		niri msg output eDP-1 on;;
	*"Built-In Display Off")
		niri msg output eDP-1 off;;
	*"Dock Display On")
		niri msg output DP-3 on;;
	*"Dock Display Off")
		niri msg output DP-3 off;;
esac
