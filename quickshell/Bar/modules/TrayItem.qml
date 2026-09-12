// bars/systemtray/TrayItem.qml
//pragma UseQApplication
pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Services.SystemTray
import Quickshell.Widgets

import Qt5Compat.GraphicalEffects

MouseArea {
    id: root

    anchors.verticalCenter: parent.verticalCenter

    required property SystemTrayItem modelData

    acceptedButtons: Qt.LeftButton | Qt.RightButton
    implicitWidth: 30
    implicitHeight: 30

    onClicked: event => {
        if (event.button === Qt.LeftButton) {
            modelData.activate();
        } else if (modelData.hasMenu) {
            menu.open();
        }
    }

    cursorShape: Qt.PointingHandCursor

    QsMenuAnchor {
        id: menu
        menu: root.modelData.menu
        anchor.window: this.QsWindow.window
        //x: 300
    }

    IconImage {
        id: trayIcon
        width: 24
        height: 24
        // visible:
        source: root.modelData.icon
        anchors.centerIn: parent

    }
}
