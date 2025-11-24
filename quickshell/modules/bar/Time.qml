import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Hyprland

Rectangle {



    property bool date: false

    implicitWidth: text.implicitWidth + 24

    anchors {
        top: parent.top
        bottom: parent.bottom
    }

    color: "transparent"

    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }

   

    Text {
        id: text

        text: date == false ? Qt.formatDateTime(clock.date, "| hh:mm |") : Qt.formatDateTime(clock.date, "| dd/mm/yy |")
        color: "#fafafa"

        font.family: "JetBrainsMono"
        font.pointSize: 9

        anchors.centerIn: parent
    }

    MouseArea {
            id: mouseArea
            anchors.fill: parent
            
            onClicked: {
                date = date == true ? false : true
            }
        }

}