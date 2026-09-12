#!/bin/bash
# by rover cube

all_text=("ShutDown" "Reboot" "Logout" "Cancel")
all_commands=("shutdown now" "reboot" "hyprctl dispatch exit" "exit")

rofi_theme="${HOME}/.config/rofi/themes/shut-down.rasi "

# first pop up
selection=$(echo -e "${all_text[0]}\n${all_text[1]}\n${all_text[2]}\n${all_text[3]}" | rofi -dmenu -theme $rofi_theme )
[[ -n "$selection" ]] || exit 1

# get index
for i in $(seq 0 3 ); do
    if [[ $selection == ${all_text[$i]} ]]; then
        index=$i
    fi
done

if [[ $selection == ${all_text[3]} ]]; then
    ${all_commands[3]}
fi

confirm=$(echo -e "$selection now\nCancel" | rofi -dmenu -theme $rofi_theme)
[[ -n "$confirm" ]] || exit 1
if [[ $confirm == "$selection now" ]]; then
    ${all_commands[$index]}
else
    ${all_commands[3]}
fi
