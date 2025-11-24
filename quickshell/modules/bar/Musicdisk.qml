import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Hyprland

Rectangle {
    property int width_size: 32

    implicitWidth: width_size

    anchors {
        top: parent.top
        bottom: parent.bottom
    }

    color: "transparent"

    AnimatedImage {
        id: icon

        source: "root:modules/bar/images/music.gif"
        width: width_size
        height: 28
        
        Process{
            id: cmd
            running: false
            command: ["playerctl","play-pause"]
        }

        // open menu on click
        MouseArea {
            id: mouseArea
            anchors.fill: parent
            onClicked: cmd.running = true
        }

        anchors.left: parent.left
        anchors.top: parent.top
        anchors.bottom: parent.bottom
    }
}