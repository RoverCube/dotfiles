#!/bin/bash

dir="${HOME}/Downloads"
rofi="rofi -dmenu"

selection=$(ls "${dir}" | grep "discord" | $rofi)

[[ -n "$selection" ]] || exit 1
pkexec sudo dpkg -i "$dir/${selection}"
kitty sh -c "$(curl -sS https://vencord.dev/install.sh)"
rm "$dir/${selection}"

killall discord
discord

exit 0

