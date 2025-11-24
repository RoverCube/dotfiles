#!/bin/bash

dir="${HOME}/Downloads"
rofi="rofi -dmenu"

selection=$(ls "${dir}" | $rofi)

[[ -n "$selection" ]] || exit 1
sudo dpkg -i "$dir/${selection}
discord

exit 0

