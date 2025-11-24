#!/bin/bash

# Requirements
# 
# archlinux
# pacman
cred='\033[0;31m'
cyellow='\033[1;33m'
cblue='\033[0;34m'
cpurple='\033[0;35m'
cgreen='\033[0;32m'
cnone='\033[0m'

# Variables
github_adress="https://github.com/RoverCube/dotfiles.git"
p_list_size=46
program_list=(
    [0]="${cred}git${cnone}"
    [1]="${cred}yay${cnone}"
    [2]="${cred}flatpak${cnone}"
    [3]="${cred}unzip${cnone}"
    [4]="${cred}dpkg${cnone}"
    [5]="${cred}os-prober${cnone}"
    [6]="${cred}ntfs-3g${cnone}"
    [7]="${cred}networkmanager${cnone}"
    [8]="${cred}network-manager-applet${cnone}"
    [9]="${cred}hyprpolkitagent${cnone}"
    [10]="${cred}htop${cnone}"
    [11]="${cred}pipewire${cnone}"
    [12]="${cred}pavucontrol${cnone}"
    [13]="${cblue}rofi${cnone}"
    [14]="${cblue}waybar${cnone}"
    [15]="${cblue}quickshell${cnone}"
    [16]="${cblue}swww && swww-daemon${cnone}"
    [17]="${cblue}cava${cnone}"
    [18]="${cblue}sxhkd${cnone}" # middle mouse copy prevent
    [19]="${cblue}ranger${cnone}"
    [20]="${cblue}nwg-look${cnone}"
    [21]="${cblue}neofetch${cnone}"
    [22]="${cblue}hyprshot${cnone}"
    [23]="${cpurple}ark${cnone}"
    [24]="${cpurple}firefox${cnone}"
    [25]="${cpurple}gparted${cnone}"
    [26]="${cpurple}grub-customizer${cnone}"
    [27]="${cpurple}gwenview${cnone}"
    [28]="${cpurple}mkvtoolnix-gui${cnone}"
    [29]="${cpurple}steam${cnone}"
    [30]="${cpurple}sober${cnone}"
    [31]="${cpurple}sklauncher${cnone}"
    [32]="${cpurple}rustdesk${cnone}"
    [33]="${cpurple}dolphin${cnone}"
    [34]="${cpurple}kwrite${cnone}"
    [35]="${cpurple}vlc${cnone}"
    [36]="${cpurple}pureref${cnone}"
    [37]="${cyellow}blender v4.3.2${cnone}"
    [38]="${cyellow}godot v4.5.1${cnone}"
    [39]="${cyellow}krita${cnone}"
    [40]="${cyellow}vs code${cnone}"
    [41]="${cyellow}obsidian${cnone}"
    [42]="${cyellow}libresprite${cnone}"
    [43]="${cyellow}blockbench${cnone}"
    [44]="${cyellow}obs${cnone}"
    [45]="${cyellow}glint${cnone}"
    [46]="${cyellow}discord${cnone}"
    [47]="${cyellow}audacity${cnone}"
)
program_activated=(
    [0]="${cgreen}V${cnone}"
    [1]="${cgreen}V${cnone}"
    [2]="${cgreen}V${cnone}"
    [3]="${cgreen}V${cnone}"
    [4]="${cgreen}V${cnone}"
    [5]="${cgreen}V${cnone}"
    [6]="${cgreen}V${cnone}"
    [7]="${cgreen}V${cnone}"
    [8]="${cgreen}V${cnone}"
    [9]="${cgreen}V${cnone}"
    [10]="${cgreen}V${cnone}"
    [11]="${cgreen}V${cnone}"
    [12]="${cgreen}V${cnone}"
    [13]="${cgreen}V${cnone}"
    [14]="${cgreen}V${cnone}"
    [15]="${cgreen}V${cnone}"
    [16]="${cgreen}V${cnone}"
    [17]="${cgreen}V${cnone}"
    [18]="${cgreen}V${cnone}"
    [19]="${cgreen}V${cnone}"
    [20]="${cgreen}V${cnone}"
    [21]="${cgreen}V${cnone}"
    [22]="${cgreen}V${cnone}"
    [23]="${cgreen}V${cnone}"
    [24]="${cgreen}V${cnone}"
    [25]="${cgreen}V${cnone}"
    [26]="${cgreen}V${cnone}"
    [27]="${cgreen}V${cnone}"
    [28]="${cgreen}V${cnone}"
    [29]="${cgreen}V${cnone}"
    [30]="${cgreen}V${cnone}"
    [31]="${cgreen}V${cnone}"
    [32]="${cgreen}V${cnone}"
    [33]="${cgreen}V${cnone}"
    [34]="${cgreen}V${cnone}"
    [35]="${cgreen}V${cnone}"
    [36]="${cgreen}V${cnone}"
    [37]="${cgreen}V${cnone}"
    [38]="${cgreen}V${cnone}"
    [39]="${cgreen}V${cnone}"
    [40]="${cgreen}V${cnone}"
    [41]="${cgreen}V${cnone}"
    [42]="${cgreen}V${cnone}"
    [43]="${cgreen}V${cnone}"
    [44]="${cgreen}V${cnone}"
    [45]="${cgreen}V${cnone}"
    [46]="${cgreen}V${cnone}"
    [47]="${cgreen}V${cnone}"
)
program_description=(
    [0]="${cred}Used to fetch all config files and apps${cnone}"
    [1]="${cred}An AUR Packet manager${cnone}"
    [2]="${cred}Packet manager | Neccesarry for especific programs${cnone}"
    [3]="${cred}Used to unzip .zip files${cnone}"
    [4]="${cred}Used to instal .deb files${cnone}"
    [5]="${cred}Used to detect other OS's in your PC${cnone}"
    [6]="${cred}Ntfs file system compatibility${cnone}"
    [7]="${cred}A Network Manager${cnone}"
    [8]="${cred}An app to use the Network Manager${cnone}"
    [9]="${cred}An agent to notify your notifications${cnone}"
    [10]="${cred}An app that shows all processes in your PC${cnone}"
    [11]="${cred}Audio${cnone}"
    [12]="${cred}Control audio${cnone}"
    [13]="${cblue}App drawer${cnone}"
    [14]="${cblue}Bar${cnone}"
    [15]="${cblue}Also Bar${cnone}"
    [16]="${cblue}Wallpaper engine (not that one...${cnone}"
    [17]="${cblue}A cool app that interacts with audio, very cool...${cnone}"
    [18]="${cblue}An app to stop the middle click paste${cnone}"
    [19]="${cblue}A TUI file explorer${cnone}"
    [20]="${cblue}An app that changes GTK themes${cnone}"
    [21]="${cblue}Cool terminal decoration${cnone}"
    [22]="${cblue}A screenshot thing${cnone}"
    [23]="${cpurple}An app that extracts files from compressed files${cnone}"
    [24]="${cpurple}Web brower${cnone}"
    [25]="${cpurple}An app to mess with your drives and acidentaly deleting one${cnone}"
    [26]="${cpurple}Grub look's preaty now${cnone}"
    [27]="${cpurple}Image viewer app${cnone}"
    [28]="${cpurple}A app to mess with .mkv files${cnone}"
    [29]="${cpurple}Steam${cnone}"
    [30]="${cpurple}Roblox with wine${cnone}"
    [31]="${cpurple}Minecraft launcher${cnone}"
    [32]="${cpurple}A app that permits you to use your PC from far away${cnone}"
    [33]="${cpurple}File manager for TUI haters and GUI lovers${cnone}"
    [34]="${cpurple}A KDE text editor that i'm using right now :o${cnone}"
    [35]="${cpurple}Video${cnone}"
    [36]="${cpurple}An app to gather references${cnone}"
    [37]="${cyellow}3D, 2D and Video editing, do you need more?${cnone}"
    [38]="${cyellow}Open source Game Engine yay!!${cnone}"
    [39]="${cyellow}Drawing app${cnone}"
    [40]="${cyellow}App to code in${cnone}"
    [41]="${cyellow}App to write shit in${cnone}"
    [42]="${cyellow}App to pixel art that looks like a paid app that no one knows${cnone}"
    [43]="${cyellow}App to make Minecraft mods and nothing else${cnone}"
    [44]="${cyellow}App to record and / or stream${cnone}"
    [45]="${cyellow}App to mess with Git${cnone}"
    [46]="${cyellow}DONT CHAT WITH MINOR FOR THE LOVE OF GOD!${cnone}"
    [47]="${cyellow}edit_audio(audio.audio)${cnone}"
)
d_list_size=12
dot_list=(
    [0]="blender"
    [1]="cava"
    [2]="godot"
    [3]="hyprland"
    [4]="kitty"
    [5]="libresprite"
    [6]="neofetch"
    [7]="quickshell"
    [8]="rofi"
    [9]="scripts"
    [10]="sxhkd"
    [11]="waybar"
    [12]="krita"
)
dot_activated=(
    [0]="${cgreen}V${cnone}"
    [1]="${cgreen}V${cnone}"
    [2]="${cgreen}V${cnone}"
    [3]="${cgreen}V${cnone}"
    [4]="${cgreen}V${cnone}"
    [5]="${cgreen}V${cnone}"
    [6]="${cgreen}V${cnone}"
    [7]="${cgreen}V${cnone}"
    [8]="${cgreen}V${cnone}"
    [9]="${cgreen}V${cnone}"
    [10]="${cgreen}V${cnone}"
    [11]="${cgreen}V${cnone}"
    [12]="${cgreen}V${cnone}"
)
dot_description=(
    [0]="blender"
    [1]="cava"
    [2]="godot"
    [3]="hyprland"
    [4]="kitty"
    [5]="libresprite"
    [6]="neofetch"
    [7]="quickshell"
    [8]="rofi"
    [9]="scripts"
    [10]="sxhkd"
    [11]="waybar"
    [12]="krita"
)



# $1 Thing
if [[ $1 == "" ]] then
echo -e "Specify your \e[4mHOME\e[24m directory!
    by ./install_script.sh \e[4mDIRECTORY\e[24m\b
    examples:
        - ./install_script.sh /home/\e[4mYOURUSER\e[24m
        - ./install_script.sh \e[4m~\e[24m"
exit
fi

clear

# Warning
directory=$1
echo -e "${cblue}directory chosen $1${cnone}\n
${cred}\e[4mPLEASE MAKE SURE TO READ EVERYTHING!\e[24m${cnone}
please proceed with caution ;]"

menu() {
    echo -e "
--- Instalation Menu ---
  ${cyellow}[1] List programs to be installed${cnone}
  ${cyellow}[2] List commands to be used${cnone}
  ${cpurple}[3] Chose programs to install${cnone}
  ${cpurple}[4] Chose programs to install${cnone}
  ${cgreen}[5] Preserve old configs${cnone}
  ${cblue}[6] Install programs and dotfiles${cnone}
  ${cblue}[7] Install only programs${cnone}
  ${cblue}[8] Install only dotfiles${cnone}
  ${cred}[0] Cancel instalation${cnone}"

    read menu1
    options $menu1
    echo -e "\n"
}

app_selection() {
    echo -e "${cpurple}--- select programs ---${cnone}

  select by inputing the correspodent number of said program

  [X] exit  [V] selected   [F] deselected
  "
    for x in $(seq 0 $p_list_size ); do
        if [[ ${program_activated[$x]} = "true" ]]; then
            echo -e "  [${x}]  [${program_activated[$x]}]   ${program_list[$x]} | ${program_description[$x]}"
        else
            echo -e "  [${x}]  [${program_activated[$x]}]  ${program_list[$x]} | ${program_description[$x]}"
        fi
    done

    echo -e "\n"
    read selection

    if [[ $selection == "X" ]]; then
        menu
    fi
    for x in $(seq 0 $p_list_size ); do
        if [[ $x == $selection ]]; then
            if [[ ${program_activated[$x]} == "${cgreen}V${cnone}" ]]; then
                program_activated[$x]="${cred}F${cnone}"
            else
                program_activated[$x]="${cgreen}V${cnone}"
            fi
        fi
    done
    clear
    app_selection
}

dot_selection() {

}

preserve_old_config() {
    echo -e "${cgreen}--- preserve old configs ---${cnone}\n
    keep it in mind that this will ONLY save your configs on your chosen directory
    to exit hit ${cred}[ctrl + c]${cnone}
    if you want to save it somewere else you'll need to input just '/'

    In witch folder do wish to preserve your old configs?
        - $directory"

    read folder

    if [[ $folder == '/' ]]; then
        echo -e "you have chosen to copy your old configs somewere else\n    please input your desired folder
        - /"
        read rooted_folder

        echo -e "    $rooted_folder \n    please check if said folder dosent already exist\n\n    input [y] to confirm, to deny input anything else"
        read consent

        if [[ $consent == "y" ]]; then
            echo -e "keep in mind this could take a while..."
            cp -r -i "$directory" "$rooted_folder"
        fi
    else
        echo -e "    $directory$folder \n    please check if said folder dosent already exist\n\n    input [y] to confirm, to deny input anything else\n"
        read consent

        if [[ $consent == "y" ]]; then
            echo -e "\nkeep in mind this could take a while..."
            cp -r -i "$directory" "$directory$folder"
        fi
    fi
}

options() {
    clear
    # ------------------ 1 ------------------
    if [[ $1 == "1" ]]; then
        echo -e "${cyellow}--- Programs ---${cnone}\n"
        for x in $(seq 0 $p_list_size ); do
            echo -e " - ${program_list[$x]} | ${program_description[$x]}"
        done
        menu
    # ------------------ 2 ------------------
    elif [[ $1 == "2" ]]; then
        echo "WIP"
        menu
    # ------------------ 3 ------------------
    elif [[ $1 == "3" ]]; then
        app_selection
    # ------------------ 4 ------------------
    elif [[ $1 == "5" ]]; then
        dot_selection
    # ------------------ 5 ------------------
    elif [[ $1 == "5" ]]; then
        preserve_old_config
    # ------------------ 6 ------------------
    elif [[ $1 == "6" ]]; then
        echo "WIP"
        menu
    # ------------------ 7 ------------------
    elif [[ $1 == "7" ]]; then
        echo "WIP"
        menu
    # ------------------ 8 ------------------
    elif [[ $1 == "8" ]]; then
        echo "SEX"
    # ------------------ 0 ------------------
    elif [[ $1 == "0" ]]; then
        exit
    # ---------------- ERROR ----------------
    else
        echo "unknown input please try again"
        menu
    fi
}


menu
