import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Hyprland

Rectangle {

    implicitWidth: text.implicitWidth + 12 // 66
    anchors {
        top: parent.top
        bottom: parent.bottom
        verticalCenter: parent.verticalCenter
    }

    color: "transparent"

    Text {
        id: text

        anchors.centerIn: parent

        font.family: "Propaganda"

        text: "I"
        color: "#365aff"
    }

}
