import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Hyprland

Rectangle {


    anchors.verticalCenter: parent.verticalCenter

    implicitWidth: texttext.implicitWidth + 12 // 66

    anchors {
        top: parent.top
        bottom: parent.bottom
    }

    color: "transparent"

    Text {
        id: texttext

        anchors.centerIn: parent

        font.family: "Propaganda"
        font.pointSize: 10

        text: "zer0 I os"
        color: "#365aff"
    }

}
