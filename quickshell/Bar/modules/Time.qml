import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Hyprland

Rectangle {

    anchors.verticalCenter: parent.verticalCenter

    property bool date: false

    implicitWidth: text.implicitWidth + 24

    anchors {
        top: parent.top
        bottom: parent.bottom
        bottomMargin: 3
    }

    color: "transparent"

    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }

   

    Text {
        id: text

        text: date == false ? Qt.formatDateTime(clock.date, "I hh:mm I") : Qt.formatDateTime(clock.date, "I dd/MM/yy I")
        color: "#365aff"

        font.family: "Propaganda"
        font.pointSize: 12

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
