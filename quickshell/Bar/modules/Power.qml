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
        verticalCenter: parent.verticalCenter
    }

    color: "transparent"

    AnimatedImage {
        id: icon

        source: mouseArea.pressed ? "root:images/bar/powerPress.gif" : mouseHover.hovered ? "root:images/bar/powerHover.gif" : "root:images/bar/power.gif"
        width: width_size
        height: 28
        
        Process{
            id: cmd
            running: false
            command: ["qs","-p","/home/rovercube/.config/quickshell/PowerMenu/shell.qml"]
        }

        // open menu on click
        MouseArea {
            id: mouseArea
            anchors.fill: parent
            onClicked: cmd.running = true
            cursorShape: Qt.PointingHandCursor
        }

        // mouse hover handler
        HoverHandler {
            id: mouseHover
            acceptedDevices: PointerDevice.AllDevices
        }

        anchors.left: parent.left
        anchors.top: parent.top
        anchors.bottom: parent.bottom
    }
}
