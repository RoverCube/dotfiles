import QtQuick
import Quickshell
import Quickshell.Wayland
import Quickshell.Io

Item {
    id: bg

    focus: true

    readonly property var commands: ["shutdown now","reboot","hyprctl dispatch 'hl.dsp.exit()'"]

    Slice {
        anchors.centerIn: parent

        width: collon.implicitWidth+ 15
        height: collon.implicitHeight+ 15

        Row {
            id: collon

            spacing: 2

            anchors.centerIn: parent

            PowerButton {
                command: bg.commands[0]
                icon: "root:images/shutdown.png"
                shortcut: "S"
            }
            PowerButton {
                command: bg.commands[1]
                icon: "root:images/reboot.png"
                shortcut: "r"
            }
            PowerButton {
                command: bg.commands[2]
                icon: "root:images/exit.png"
                shortcut: "e"
            }
        }
    }
    Shortcut {
        sequence: "S"
        onActivated: {Quickshell.execDetached(["sh", "-c", bg.commands[0]])}}
    Shortcut {
        sequence: "R"
        onActivated: {Quickshell.execDetached(["sh", "-c", bg.commands[1]])}}
    Shortcut {
        sequence: "E"
        onActivated: {Quickshell.execDetached(["sh", "-c", bg.commands[2]])}}
    Keys.onEscapePressed: Qt.quit()
    MouseArea {
        z: -1
        anchors.fill: parent
        onClicked: Qt.quit()
    }
}
