import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Hyprland
import QtQuick.Controls
Rectangle {
    property int width_size: 29

    implicitWidth: width_size
    anchors {
        top: parent.top
        bottom: parent.bottom
    }

    color: "transparent"

    AnimatedImage {
        id: icon
        fillMode: Image.PreserveAspectFit
        source: menu.visible ? "root:images/bar/iconClose.gif": mouseArea.pressed ? "root:images/bar/iconPress.gif" : mouseArea.hovered ? "root:images/bar/iconHover.gif" : "root:images/bar/icon.gif"
        width: width_size
        height: 30
        
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.bottom: parent.bottom

        // open menu on click
        MouseArea {
            id: mouseArea
            anchors.fill: parent
            onClicked: menu.visible = ! menu.visible
            cursorShape: Qt.PointingHandCursor
            hoverEnabled: true
        }

        // menu
        PanelWindow {
            id: menu

            exclusionMode: ExclusionMode.Ignore
            WlrLayershell.layer: WlrLayer.Overlay

            visible: false
            anchors.top: true
            anchors.left: true
            height: column.implicitHeight
            width: 30

            margins.top: 30

            Slice {}

            property int goto: 1
            property var numbers: [ "", "root:images/bar/workspace-text/1.png", "root:images/bar/workspace-text/2.png", "root:images/bar/workspace-text/3.png", "root:images/bar/workspace-text/4.png", "root:images/bar/workspace-text/5.png", "root:images/bar/workspace-text/6.png", "root:images/bar/workspace-text/7.png", "root:images/bar/workspace-text/8.png", "root:images/bar/workspace-text/9.png", "root:images/bar/workspace-text/10.png"]

            Column {
                id: column
                width: 30
                topPadding: 3
                bottomPadding: 3
                spacing: 2
                // open rofi
                Image {
                    source: "root:/images/bar/menuRofi.png"
                    height: 24
                    width: 24
                    anchors.horizontalCenter: parent.horizontalCenter
                    MouseArea {
                        onClicked: Quickshell.execDetached(["sh","-c","rofi -show drun -theme ${HOME}/.config/rofi/themes/app-menu.rasi"]), menu.visible=false, menu.goto=1
                        cursorShape: Qt.PointingHandCursor;anchors.fill: parent}
                }
                // open kitty
                Image {
                    source: "root:/images/bar/menuKitty.png"
                    height: 24
                    width: 24
                    anchors.horizontalCenter: parent.horizontalCenter
                    MouseArea {
                        onClicked: Quickshell.execDetached(["kitty"]), menu.visible=false, menu.goto=1
                        cursorShape: Qt.PointingHandCursor;anchors.fill: parent}
                }
                // open dolphin
                Image {
                    source: "root:/images/bar/menuFileManager.png"
                    height: 24
                    width: 24
                    anchors.horizontalCenter: parent.horizontalCenter
                    MouseArea {
                        onClicked: Quickshell.execDetached(["sh","-c","dolphin & kbuildsycoca6"]), menu.visible=false, menu.goto=1
                        cursorShape: Qt.PointingHandCursor;anchors.fill: parent}
                }
                //add
                Image {
                    source: "root:/images/bar/menuAddWorkspace.png"
                    height: 24
                    width: 24
                    anchors.horizontalCenter: parent.horizontalCenter
                    MouseArea {
                        onClicked: if (menu.goto != 10) {menu.goto = menu.goto + 1} else {menu.goto = 1}
                        cursorShape: Qt.PointingHandCursor;anchors.fill: parent}
                }
                // go to workspace
                Image {
                    source: goToMouse.hovered == true ? "root:/images/bar/menuGoToWorkspace.png" : menu.numbers[menu.goto];
                    width: 24;
                    height: 24;

                    anchors.horizontalCenter: parent.horizontalCenter
                    Image {width: 24;height: 24;source: "root:/images/bar/menuBorder.png";anchors.centerIn: parent}
                    MouseArea {
                        id: goToMouse; hoverEnabled: true
                        onClicked: Hyprland.dispatch("hl.dsp.focus({ workspace ="+menu.goto+"})"), menu.visible=false, menu.goto=1;
                        cursorShape: Qt.PointingHandCursor;anchors.fill: parent}
                }
                // sub
                Image {
                    source: "root:/images/bar/menuSubWorkspace.png"
                    height: 24
                    width: 24
                    anchors.horizontalCenter: parent.horizontalCenter
                    MouseArea {
                        onClicked: if (menu.goto != 1) {menu.goto = menu.goto - 1} else {menu.goto = 10}
                        cursorShape: Qt.PointingHandCursor;anchors.fill: parent}
                }
                // move window
                Image {
                    source: "root:/images/bar/menuMoveWindow.png"
                    height: 24
                    width: 24
                    anchors.horizontalCenter: parent.horizontalCenter
                    Image {width: 24;height: 24;source: "root:/images/bar/menuBorder.png";anchors.centerIn: parent}

                    MouseArea {
                        onClicked: Hyprland.dispatch("hl.dsp.window.move({ workspace ="+menu.goto+"})"), menu.visible=false, menu.goto=1;
                        onPressAndHold: Hyprland.dispatch("hl.dsp.window.move({ workspace ="+menu.goto+", follow = false})"), menu.visible=false, menu.goto=1;
                        cursorShape: Qt.PointingHandCursor;anchors.fill: parent}
                }
                // close window
                Image {
                    source: "root:/images/bar/menuCloseWindow.png"
                    height: 24
                    width: 24
                    anchors.horizontalCenter: parent.horizontalCenter
                    Image {width: 24;height: 24;source: "root:/images/bar/menuBorder.png";anchors.centerIn: parent}

                    MouseArea {
                        onClicked: Hyprland.dispatch("hl.dsp.window.close()"), menu.visible=false, menu.goto=1;
                        cursorShape: Qt.PointingHandCursor;anchors.fill: parent}
                }
            }
        }
    }
}
