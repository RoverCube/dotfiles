import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Hyprland

Rectangle {

    id: workspaceS

    width: workspacesRow.implicitWidth

    property var numbersDefault: [ "",
        "root:images/bar/workspace-text/1.png",
        "root:images/bar/workspace-text/2.png",
        "root:images/bar/workspace-text/3.png",
        "root:images/bar/workspace-text/4.png",
        "root:images/bar/workspace-text/5.png",
        "root:images/bar/workspace-text/6.png",
        "root:images/bar/workspace-text/7.png",
        "root:images/bar/workspace-text/8.png",
        "root:images/bar/workspace-text/9.png",
        "root:images/bar/workspace-text/10.png"
    ]
    property var numbersActive: [ "",
        "root:images/bar/workspace-text/1-active.png",
        "root:images/bar/workspace-text/2-active.png",
        "root:images/bar/workspace-text/3-active.png",
        "root:images/bar/workspace-text/4-active.png",
        "root:images/bar/workspace-text/5-active.png",
        "root:images/bar/workspace-text/6-active.png",
        "root:images/bar/workspace-text/7-active.png",
        "root:images/bar/workspace-text/8-active.png",
        "root:images/bar/workspace-text/9-active.png",
        "root:images/bar/workspace-text/10-active.png"
    ]
    property var workspacesBg: [ "root:images/bar/workspace-default.png",
        "root:images/bar/workspace-active.png",
        "root:images/bar/workspace-hover.png",
        "root:images/bar/workspace-fullscreen.png",
        "root:images/bar/workspace-urgent.png",
    ]

    property var specialIcon: "root:images/bar/workspace-text/special.png"

    property var currentworkspace: '0'

    anchors {
        top: parent.top
        bottom: parent.bottom
    }

    color: "transparent"


    Row {
        id: workspacesRow

        //property int workspaceId
        //Hyprland.focusedMonitor.activeWorkspace.id == workspacesRow.workspaceId

        anchors {
            verticalCenter: parent.verticalCenter
        }
        
        Repeater {
            model: Hyprland.workspaces 

            Rectangle {
                width: 25
                height: 24
                
                anchors.verticalCenter: parent

                // changes color based on active > hovered > urgent > none
                color: "transparent"

                // change workspace on click
                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: event => {

                        if (modelData.id != currentworkspace) {
                            if (modelData.id == -98) {
                                Hyprland.dispatch('hl.dsp.workspace.toggle_special("magic")');
                            }
                            else {
                                Hyprland.dispatch("hl.dsp.focus({ workspace ="+modelData.id+"})");
                            }
                        }
                    }
                }

                // mouse hover handler
                HoverHandler {
                    id: mouseHover
                    acceptedDevices: PointerDevice.AllDevices
                }
                // active ? hover ? urgent ? fullscreen : default
                Image {
                    source: modelData.active ? workspacesBg[1] : mouseHover.hovered ? workspacesBg[2]: modelData.urgent ? workspacesBg[4] : modelData.hasFullscreen ? workspacesBg[3] : workspacesBg[0]
                }
                // Numbers
                Image {
                    source: modelData.id == -98 ? specialIcon : modelData.active ? numbersDefault[modelData.id] : modelData.hasFullscreen ? numbersDefault[modelData.id] : numbersDefault[modelData.id]
                }
            }
        }
    }
}
