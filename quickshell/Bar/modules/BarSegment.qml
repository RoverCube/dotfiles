import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Hyprland

import "root:modules" as Mod

Rectangle {
    anchors {
        top: parent.top
        bottom: parent.bottom
    }

    property Row rowRow

    color: "transparent"

    Mod.Slice {
        id: slice
        anchors.leftMargin: - slice.horizontal_padding
        anchors.rightMargin: - slice.horizontal_padding
    }
    width: Math.round(rowRow.implicitWidth + slice.horizontal_padding)

}
