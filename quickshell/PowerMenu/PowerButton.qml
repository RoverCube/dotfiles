import QtQuick
import QtQuick.Layouts
import Qt.labs.folderlistmodel
import Quickshell
import Quickshell.Io


Rectangle {
    id: powerButton

    width: 52
    height: 100

    color: "transparent"

    MouseArea {
        anchors.fill: parent
        onClicked: Quickshell.execDetached(["sh", "-c", powerButton.command])
        cursorShape: Qt.PointingHandCursor
    }
    anchors.verticalCenter: parent.verticalCenter

    property string command: ""
    property string icon: ""
    property string shortcut: ""

    Image {
        source: powerButton.icon
        anchors.verticalCenter: parent.verticalCenter
        smooth: false
        width: parent.width
        height: parent.height
    }
}
