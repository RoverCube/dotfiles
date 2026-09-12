#!/bin/bash

# Requirements: archlinux, pacman & grub

cred='\033[0;31m'
cyellow='\033[1;33m'
cblue='\033[0;34m'
cpurple='\033[0;35m'
cgreen='\033[0;32m'
cnone='\033[0m'

# Variables
github_adress="https://github.com/RoverCube/dotfiles.git"
p_list_size=47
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
d_list_size=14
dot_list=(
    [0]="audacity"
    [1]="blender"
    [2]="cava"
    [3]="godot"
    [4]="hyprland"
    [5]="kitty"
    [6]="libresprite"
    [7]="neofetch"
    [8]="obsidian"
    [9]="quickshell"
    [10]="rofi"
    [11]="scripts"
    [12]="sxhkd"
    [13]="waybar"
    [14]="krita"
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
    [13]="${cgreen}V${cnone}"
    [14]="${cgreen}V${cnone}"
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
    echo -e "--- Instalation Menu ---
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

show_apps() {
    echo -e "${cyellow}--- program list ---${cnone}\n"
    for x in $(seq 0 $p_list_size ); do
        echo -e " - ${program_list[$x]} | ${program_description[$x]}"
    done
    menu
}
show_commands() {
    echo -e "${cyellow}--- command list ---${cnone}\n"


}
app_selection() {
    echo -e "${cpurple}--- select programs ---${cnone}

  select by inputing the correspodent number of said program

  [X] exit  [${cgreen}V${cnone}] selected   [${cred}F${cnone}] deselected\n"
    for x in $(seq 0 $p_list_size ); do
        if [[ ${program_activated[$x]} = "true" ]]; then
            echo -e "  [${x}]  [${program_activated[$x]}]   ${program_list[$x]} | ${program_description[$x]}"
        else
            echo -e "  [${x}]  [${program_activated[$x]}]  ${program_list[$x]} | ${program_description[$x]}"
        fi
    done

    echo -e "\n"
    read selection

    if [ $selection == "X" ] || [ $selection == "x" ]; then
        clear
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
    echo -e "${cpurple}--- select dots ---${cnone}

  select by inputing the correspodent number of said dot

  [X] exit  [${cgreen}V${cnone}] selected   [${cred}F${cnone}] deselected\n"

  for x in $(seq 0 $d_list_size ); do
        if [[ ${dot_activated[$x]} = "true" ]]; then
            echo -e "  [${x}]  [${dot_activated[$x]}]   ${dot_list[$x]}"
        else
            echo -e "  [${x}]  [${dot_activated[$x]}]  ${dot_list[$x]}"
        fi
    done

    echo -e "\n"
    read selection

    if [ $selection == "X" ] || [ $selection == "x" ]; then
        clear
        menu
    fi
    for x in $(seq 0 $d_list_size ); do
        if [[ $x == $selection ]]; then
            if [[ ${dot_activated[$x]} == "${cgreen}V${cnone}" ]]; then
                dot_activated[$x]="${cred}F${cnone}"
            else
                dot_activated[$x]="${cgreen}V${cnone}"
            fi
        fi
    done
    clear
    dot_selection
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
        else
            menu
        fi

    else
        echo -e "    $directory$folder \n    please check if said folder dosent already exist\n\n    input [y] to confirm, to deny input anything else\n"
        read consent

        if [[ $consent == "y" ]]; then
            echo -e "\nkeep in mind this could take a while..."
            cp -r -i "$directory" "$directory$folder"
        else
            menu
        fi
    fi
}
in_programs() {
    pacmanp=""
    yayo=""
    flatp=""

    if [[ ${program_activated[0]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} git"
    fi
    if [[ ${program_activated[1]} == "${cgreen}V${cnone}" ]]; then

        if [[ ! -e "${HOME}/Programs" ]]; then
            mkdir ${HOME}/Programs
        fi


        if [[ ! -e "${HOME}/Programs/yay" ]]; then
            echo -e "${cblue}--- Installing Yay ---${cnone}"
            git clone https://aur.archlinux.org/yay.git ${HOME}/Programs/yay
            makepkg -siD ${HOME}/Programs/yay
        fi


    fi
    if [[ ${program_activated[2]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} flatpak"
    fi
    if [[ ${program_activated[3]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} unzip"
    fi
    if [[ ${program_activated[4]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} dpkg"
    fi
    if [[ ${program_activated[5]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} os-prober" # change grub
    fi
    if [[ ${program_activated[6]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} ntfs-3g"
    fi
    if [[ ${program_activated[7]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} networkmanager"
    fi
    if [[ ${program_activated[8]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} network-manager-applet"
    fi
    if [[ ${program_activated[9]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} hyprpolkitagent"
    fi
    if [[ ${program_activated[10]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} htop"
    fi
    if [[ ${program_activated[11]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} pipewire"
    fi
    if [[ ${program_activated[12]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} pavucontrol"
    fi
    if [[ ${program_activated[13]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} rofi"
    fi
    if [[ ${program_activated[14]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} waybar"
    fi
    if [[ ${program_activated[15]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} quickshell" # quickshell-git on yay
    fi
    if [[ ${program_activated[16]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} swww swww-daemon"
    fi
    if [[ ${program_activated[17]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} cava"
    fi
    if [[ ${program_activated[18]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} sxhkd"
    fi
    if [[ ${program_activated[19]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} ranger"
    fi
    if [[ ${program_activated[20]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} nwg-look"
    fi
    if [[ ${program_activated[21]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} neofetch"
    fi
    if [[ ${program_activated[22]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} hyprshot"
    fi
    if [[ ${program_activated[23]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} ark"
    fi
    if [[ ${program_activated[24]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} firefox"
    fi
    if [[ ${program_activated[25]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} gparted"
    fi
    if [[ ${program_activated[26]} == "${cgreen}V${cnone}" ]]; then
        yayp="${yayp} grub-customizer"
    fi
    if [[ ${program_activated[27]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} gwenview"
    fi
    if [[ ${program_activated[28]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} mkvtoolnix-gui"
    fi
    if [[ ${program_activated[29]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} steam"
    fi
    if [[ ${program_activated[30]} == "${cgreen}V${cnone}" ]]; then
        flatp="${flatp} sober"
    fi
    if [[ ${program_activated[31]} == "${cgreen}V${cnone}" ]]; then

        pacmanp="${pacmanp} curl"

        if [[ ! -e "${HOME}/Programs" ]]; then
            mkdir ${HOME}/Programs
        fi

        if [[ ! -f "${HOME}/Programs/SKLauncher.jar" ]]; then
            echo -e "${cblue}--- Installing SKLauncher ---${cnone}"
            curl https://skmedix.pl/binaries/skl/3.2.12/SKlauncher-3.2.12.jar -o ${HOME}/Programs/SKLauncher.jar
        fi
        if [[ -f "${HOME}/.local/share/applications/SKLauncher.desktop" ]]; then
            rm ${HOME}/.local/share/applications/SKLauncher.desktop
        fi

        touch ${HOME}/.local/share/applications/SKLauncher.desktop
        echo "[Desktop Entry]" >> ${HOME}/.local/share/applications/SKLauncher.desktop
        echo "Comment=" >> ${HOME}/.local/share/applications/SKLauncher.desktop
        echo "Exec=java -jar ${HOME}/Programs/SKLauncher.jar" >> ${HOME}/.local/share/applications/SKLauncher.desktop
        echo "Icon=" >> ${HOME}/.local/share/applications/SKLauncher.desktop
        echo "Name='SKLauncher'" >> ${HOME}/.local/share/applications/SKLauncher.desktop
        echo "NoDisplay=false" >> ${HOME}/.local/share/applications/SKLauncher.desktop
        echo "Path=" >> ${HOME}/.local/share/applications/SKLauncher.desktop
        echo "StartupNotify=true" >> ${HOME}/.local/share/applications/SKLauncher.desktop
        echo "Terminal=false" >> ${HOME}/.local/share/applications/SKLauncher.desktop
        echo "TerminalOptions=" >> ${HOME}/.local/share/applications/SKLauncher.desktop
        echo "Type=Application" >> ${HOME}/.local/share/applications/SKLauncher.desktop
        echo "X-KDE-SubstituteUID=false" >> ${HOME}/.local/share/applications/SKLauncher.desktop
        echo "X-KDE-Username=" >> ${HOME}/.local/share/applications/SKLauncher.desktop
    fi
    if [[ ${program_activated[32]} == "${cgreen}V${cnone}" ]]; then
        flatp="${flatp} rustdesk"
    fi
    if [[ ${program_activated[33]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} dolphin"
    fi
    if [[ ${program_activated[34]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} kwrite"
    fi
    if [[ ${program_activated[35]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} vlc"
    fi
    if [[ ${program_activated[36]} == "${cgreen}V${cnone}" ]]; then
        yayp="${yayp} pureref"
    fi
    if [[ ${program_activated[37]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} git" # Blender 4.3.2
    fi
    if [[ ${program_activated[38]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} git" # Godot 4.5.1
    fi
    if [[ ${program_activated[39]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} krita"
    fi
    if [[ ${program_activated[40]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} code"
    fi
    if [[ ${program_activated[41]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} obsidian"
    fi
    if [[ ${program_activated[42]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} libresprite"
    fi
    if [[ ${program_activated[43]} == "${cgreen}V${cnone}" ]]; then
        yayp="${yayp} blockbench"
    fi
    if [[ ${program_activated[44]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} obs-studio"
    fi
    if [[ ${program_activated[45]} == "${cgreen}V${cnone}" ]]; then
        yayp="${yayp} glint"
    fi
    if [[ ${program_activated[46]} == "${cgreen}V${cnone}" ]]; then
        pacmanp="${pacmanp} discord"
    fi
    if [[ ${program_activated[47]} == "${cgreen}V${cnone}" ]]; then
        yayp="${yayp} audacity"
    fi

    sudo pacman -Syu --noconfirm ${pacmanp}
    yay -Sy --noconfirm ${yayp}
    flatpak install ${flatp}
}
in_dots() {
    echo sex
}
install_programs() {
    echo -e "${cblue}--- install only programs ---${cnone}
    ${cred}Instalation in 5 seconds${cnone}
    its good to note that to install many apps its needed ${cblue}sudo${cnone} / ${cblue}root${cnone} access
    this can take a while to fully download. and please accept all prompts ;]"
    sleep 5

    in_programs

    if [[ -e ${HOME}/Programs ]]; then
        echo -e "\nA folder was created at ${cblue}${HOME}/Programs${cnone} it has some programs in it"
    fi

    echo -e "\n${cgreen}Instalation finished Enjoy ;]${cnone}"

    exit
}
install_dots() {
    echo -e "${cblue}--- install only dotfiles ---${cnone}"
}
install_both() {
    echo -e "${cblue}--- install programs and dotfiles ---${cnone}"
}
options() {
    clear
    # ------------------ 1 ------------------
    if [[ $1 == "1" ]]; then
        show_apps
    # ------------------ 2 ------------------
    elif [[ $1 == "2" ]]; then
        show_commands
    # ------------------ 3 ------------------
    elif [[ $1 == "3" ]]; then
        app_selection
    # ------------------ 4 ------------------
    elif [[ $1 == "4" ]]; then
        dot_selection
    # ------------------ 5 ------------------
    elif [[ $1 == "5" ]]; then
        preserve_old_config
    # ------------------ 6 ------------------
    elif [[ $1 == "6" ]]; then
        echo "WIP"
        install_both
    # ------------------ 7 ------------------
    elif [[ $1 == "7" ]]; then
        install_programs
    # ------------------ 8 ------------------
    elif [[ $1 == "8" ]]; then
        install_dots
    # ------------------ 0 ------------------
    elif [[ $1 == "0" ]]; then
        exit
    # ---------------- ERROR ----------------
    else
        echo "${cred}unknown input please try again${cnone}"
        menu
    fi
}

menu
